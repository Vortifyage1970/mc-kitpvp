#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""把 ai-content/04-hazards-reminder.md 里的坑变成**可自动检查的不变量**。

只读 src/，不依赖第三方库。被 tools/check.py 调用；也可单独跑：
    python tools/invariants.py

每个 check_* 返回 (标题, 问题列表, 是否致命)。致命项会进 check.py 的退出码。
"""
from __future__ import annotations

import os
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "src"
DATA = SRC / "data"
FUNCS = DATA / "kitpvp" / "functions"


def _read(path: Path) -> list[str]:
    return path.read_text(encoding="utf-8").splitlines()


def _iter_mc():
    for dirpath, _d, files in os.walk(DATA):
        for name in files:
            if name.endswith(".mcfunction"):
                p = Path(dirpath, name)
                yield p, p.relative_to(ROOT).as_posix()


def _rel_func(rel: str) -> Path:
    """'kitpvp:skill/x/y' -> DATA/kitpvp/functions/skill/x/y.mcfunction"""
    return FUNCS / (rel.split(":", 1)[1] + ".mcfunction")


def _body(fn_id: str) -> str:
    p = _rel_func(fn_id)
    return p.read_text(encoding="utf-8") if p.exists() else ""


# --------------------------------------------------------------------------
# 1) 快照首行：`used > last` 的接收函数（或其 2 层内调用）必须推进同一个 last
# --------------------------------------------------------------------------
TRIG = re.compile(
    r"if score @s kitpvp\.(\w+_used) > @s kitpvp\.(\w+_last) run function (kitpvp:\S+)"
)


def check_snapshot() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            m = TRIG.search(s)
            if not m:
                continue
            used, last, fn = m.group(1), m.group(2), m.group(3)
            # 触发所在函数（同文件）或接收函数（2 层内）任一推进了 last 即可
            found = f"kitpvp.{last}" in p.read_text(encoding="utf-8")
            seen, frontier = set(), [fn]
            for _depth in range(3):
                if found:
                    break
                nxt = []
                for f in frontier:
                    if f in seen:
                        continue
                    seen.add(f)
                    body = _body(f)
                    if f"kitpvp.{last}" in body:
                        found = True
                        break
                    nxt += re.findall(r"function (kitpvp:\S+)", body)
                frontier = nxt
            if not found:
                bad.append(f"{rel}:{n}  {used} > {last} 的接收函数 {fn}（2 层内）没有推进 {last}")
    return "快照首行（used>last 必须推进 last）", bad, True


def check_cooldown_feedback() -> tuple[str, list[str], bool]:
    """同一冷却分数在释放函数中可能立刻变为正值，包括间接调用的补货。"""
    bad = []
    ready = re.compile(r"if score @s (kitpvp\.\w+) matches \.\.0\b")
    blocked = re.compile(r"if score @s (kitpvp\.\w+) matches 1\.\. run title @s actionbar")
    for p in (FUNCS / "skill").glob("*/*.mcfunction"):
        calls = {}
        for n, line in enumerate(_read(p), 1):
            if not line.startswith("execute "):
                continue
            if " run function " in line:
                for score in ready.findall(line):
                    calls[score] = n
            m = blocked.search(line)
            if m and m[1] in calls:
                bad.append(f"{p.relative_to(FUNCS)}:{n}  {m[1]} 冷却提示应在第 {calls[m[1]]} 行释放前判定")
    return "冷却提示先于同一分数控制的释放", bad, True


# --------------------------------------------------------------------------
# 2) kit 闸门号必须与函数内部 `kit matches N` 一致（里弓箭手 29 vs 24 那类）
# --------------------------------------------------------------------------
GATE = re.compile(r"kitpvp\.kit=(\d+).*run function (kitpvp:\S+)")
INNER = re.compile(r"kitpvp\.kit matches (\d+)")


def check_kit_gate() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            m = GATE.search(s)
            if not m:
                continue
            gate, fn = int(m.group(1)), m.group(2)
            body = _body(fn)
            inner = {int(x) for x in INNER.findall(body)}
            if inner and gate not in inner:
                bad.append(f"{rel}:{n}  闸门 kit={gate} 但 {fn} 内部 kit matches {sorted(inner)}")
    return "kit 闸门号与内部 kit matches 一致", bad, True


# --------------------------------------------------------------------------
# 3) 慢拍车道不得混入每刻必需的东西
# --------------------------------------------------------------------------
SLOW_RED = [
    (re.compile(r"_prev\b"), "每刻重建的 _prev 快照"),
    (re.compile(r"scoreboard players remove"), "每调用一次 -1 的计时器/递减"),
    (re.compile(r"(?:clear|kill) @e\[type=minecraft:item"), "掉落实体清理"),
    (re.compile(r"_timer\b"), "每刻递减的 _timer"),
]


def check_slow_lanes() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    for lane in ("slow2", "slow4"):
        p = FUNCS / "tick" / f"{lane}.mcfunction"
        if not p.exists():
            continue
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if not s or s.startswith("#"):
                continue
            if lane == "slow2" and " as @a" not in s:
                bad.append(f"tick/slow2:{n} 空服时会跳过此函数，独立实体任务需移出")
            for rx, why in SLOW_RED:
                if rx.search(s):
                    bad.append(f"tick/{lane}.mcfunction:{n}  混入{why}: {s[:70]}")
    return "慢拍车道只放幂等判定", bad, True


# --------------------------------------------------------------------------
# 4) 七处同步：kit id 在 info/list/give_kit/random 都要对得上
# --------------------------------------------------------------------------
def _kit_ids() -> dict[int, str]:
    out: dict[int, str] = {}
    kit_dir = FUNCS / "kit"
    for p in kit_dir.glob("*.mcfunction"):
        if p.stem.startswith("random"):  # 随机池不是职业
            continue
        for line in _read(p):
            m = re.search(r"scoreboard players set @s kitpvp\.kit (\d+)", line)
            if m:
                out[int(m.group(1))] = p.stem
    return out


def check_random_pools() -> tuple[str, list[str], bool]:
    bad = []
    ids = _kit_ids()
    roll = _body("kitpvp:util/random_roll")
    bits = re.findall(r"^execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp\.game (\d+)$", roll, re.M)
    if sorted(map(int, bits)) != [1 << i for i in range(10)]:
        bad.append("util/random_roll: 10 个随机位应各使用一次")
    menus = {"kit/random_classic": "classic", "kit/random_tainted": "classic_tainted",
             "kit/random_astral": "astral"}
    for name in ("kit/random", *menus, "map/random", "skill/earth/random", "skill/soul/give"):
        body = _body("kitpvp:" + name)
        if name == "skill/soul/give":
            size = re.search(r"players set #soul_count kitpvp\.game (\d+)", _body("kitpvp:load"))
            target = "@s kitpvp.soul_rand"
            if "operation #pool_size kitpvp.game = #soul_count kitpvp.game" not in body:
                bad.append(f"{name}: 抽取前未使用魂石池大小")
        else:
            size = re.search(r"players set #pool_size kitpvp\.game (\d+)", body)
            target = "#rng kitpvp.game" if name == "map/random" else "@s kitpvp.rng"
        slots = re.findall(rf"^execute if score {re.escape(target)} matches (\d+) run ", body, re.M)
        if not size or not 1 <= int(size[1]) <= 1024 or sorted(map(int, slots)) != list(range(int(size[1]))):
            bad.append(f"{name}: 池大小或序号不合法，应从 0 连续且不重复")
        draw = "function kitpvp:util/random_index"
        if target.startswith("@s"):
            draw += f"\nscoreboard players operation {target} = #rng kitpvp.game"
        if draw not in body:
            bad.append(f"{name}: 未使用统一抽取函数")
        if name in menus:
            menu = _body("kitpvp:kit/list/" + menus[name])
            expected = re.findall(r"kitpvp:kit/info/(\w+)", menu)
            actual = [ids.get(int(i), f"未知职业 {i}") for i in
                      re.findall(r"run scoreboard players set @s kitpvp\.kit (\d+)", body)]
            if sorted(actual) != sorted(expected) or len(actual) != len(set(actual)):
                bad.append(f"{name}: 分类菜单和池不一致或重复，差异 {sorted(set(actual) ^ set(expected))}")
    return "随机池序号连续、池大小正确、分类与菜单一致", bad, True


def _check_kit_sync_impl() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    ids = _kit_ids()
    # random 映射
    rnd = FUNCS / "kit" / "random.mcfunction"
    rtext = rnd.read_text(encoding="utf-8") if rnd.exists() else ""
    mapped = {int(x) for x in re.findall(r"set @s kitpvp\.kit (\d+)", rtext)}
    pool = re.search(r"#pool_size kitpvp\.game (\d+)", rtext)
    if pool and int(pool.group(1)) != len(mapped):
        bad.append(f"random: #pool_size={pool.group(1)} 但映射只有 {len(mapped)} 条")
    for kid, name in sorted(ids.items()):
        if kid not in mapped:
            bad.append(f"kit {kid}（{name}）没进 random 全池映射")
        # info
        if not (FUNCS / "kit" / "info" / f"{name}.mcfunction").exists():
            bad.append(f"kit {kid}（{name}）缺 kit/info/{name}.mcfunction")
    # give_kit
    gk = FUNCS / "util" / "give_kit.mcfunction"
    gtext = gk.read_text(encoding="utf-8") if gk.exists() else ""
    for kid, name in sorted(ids.items()):
        if not re.search(rf"kitpvp\.kit matches {kid} run function kitpvp:kit/{re.escape(name)}\b", gtext):
            bad.append(f"kit {kid}（{name}）在 give_kit 里缺失或函数名不符")
    # list 菜单
    list_text = ""
    ld = FUNCS / "kit" / "list"
    if ld.is_dir():
        for p in ld.glob("*.mcfunction"):
            list_text += p.read_text(encoding="utf-8")
    for kid, name in sorted(ids.items()):
        if f"kitpvp:kit/info/{name}" not in list_text:
            bad.append(f"kit {kid}（{name}）没有出现在 kit/list 菜单里")
    return "七处同步（kit/info/list/give_kit/random 池）", bad, True


# --------------------------------------------------------------------------
# 5) team join 的队必须先在 load 里 team add
# --------------------------------------------------------------------------
def check_teams() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    load = FUNCS / "load.mcfunction"
    ltext = load.read_text(encoding="utf-8") if load.exists() else ""
    created = set(re.findall(r"^\s*team add (\S+)", ltext, re.M))
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            for team in re.findall(r"team join (\S+)", s):
                if team not in created:
                    bad.append(f"{rel}:{n}  team join {team}，但 load 里没有 team add {team}")
    return "team join 的队都在 load 里创建过", sorted(set(bad)), True


# --------------------------------------------------------------------------
# 6) bossbar add 的条都要在 reset/clear 里清掉 players
# --------------------------------------------------------------------------
def check_bossbars() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    load = FUNCS / "load.mcfunction"
    ltext = load.read_text(encoding="utf-8") if load.exists() else ""
    bars = re.findall(r"bossbar add (kitpvp:\S+)", ltext)
    # 只有"绑定到单个玩家"的条（出现过 `bossbar set <id> players @s`）才需要显式清理；
    # 每刻用 `players @a[...]` 全量重设的（tep_hud_*、以及任何组播 HUD）会自清，跳过。
    all_text = ""
    for p, _rel in _iter_mc():
        all_text += p.read_text(encoding="utf-8")
    per_player = {
        b for b in bars
        if re.search(rf"bossbar set {re.escape(b)} players @s", all_text)
        and not re.search(rf"bossbar set {re.escape(b)} players @a", all_text)
    }
    clear_text = ""
    for rel in ("game/reset", "util/clear_player"):
        pp = FUNCS / (rel + ".mcfunction")
        if pp.exists():
            clear_text += pp.read_text(encoding="utf-8")
    for bar in sorted(per_player):
        name = re.escape(bar)
        if not (re.search(rf"bossbar set {name} players", clear_text) or re.search(rf"bossbar remove {name}", clear_text)):
            bad.append(f"{bar} 是按玩家显示的，但 reset/clear_player 里没有清 players")
    return "按玩家显示的 bossbar 在 reset/clear 里清 players", bad, True


# --------------------------------------------------------------------------
# 7) 引用了但 load 里没建的 objective
# --------------------------------------------------------------------------
OBJ_REF = [
    re.compile(r"scoreboard players \w+ \S+ (kitpvp\.\w+)"),
    re.compile(r"if score \S+ (kitpvp\.\w+)"),
    re.compile(r"store result score \S+ (kitpvp\.\w+)"),
    re.compile(r"operation \S+ (kitpvp\.\w+)"),
]


def check_objective_refs() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    load = FUNCS / "load.mcfunction"
    ltext = load.read_text(encoding="utf-8") if load.exists() else ""
    defined = set(re.findall(r"scoreboard objectives add (kitpvp\.\w+)", ltext))
    ref: dict[str, str] = {}
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if not s or s.startswith("#"):
                continue
            for rx in OBJ_REF:
                for obj in rx.findall(s):
                    ref.setdefault(obj, f"{rel}:{n}")
    for obj in sorted(ref):
        if obj not in defined:
            bad.append(f"{ref[obj]}  引用了未在 load 里建的 objective {obj}")
    return "引用的 objective 都在 load 里建过", bad, True


# --------------------------------------------------------------------------
# 8) matches 后面不能跟逗号列表
# --------------------------------------------------------------------------
def check_matches_comma() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    rx = re.compile(r"matches\s+[^\s]*\d\s*,\s*\d")
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            if rx.search(s):
                bad.append(f"{rel}:{n}  matches 用了逗号列表: {s[:70]}")
    return "matches 不写逗号列表", bad, True


# --------------------------------------------------------------------------
# 提示（非致命）：同一颗刷怪蛋被"职业令牌 + 魂石"共用 —— 需要 dispatch
# --------------------------------------------------------------------------
def hints_shared_eggs() -> list[str]:
    load = FUNCS / "load.mcfunction"
    ltext = load.read_text(encoding="utf-8") if load.exists() else ""
    crit = {}
    for line in ltext.splitlines():
        m = re.search(r"scoreboard objectives add (kitpvp\.\w+) minecraft\.used:(minecraft\.\w+_spawn_egg)", line)
        if m:
            crit.setdefault(m.group(2), []).append(m.group(1))
    out = []
    for egg, objs in sorted(crit.items()):
        if len(objs) > 1:
            soul = [o for o in objs if o.startswith("kitpvp.soul_") or o.startswith("kitpvp.")]
            tagged = sorted(objs)
            out.append(f"{egg} 被 {len(objs)} 个 objective 共用: {', '.join(tagged)} —— 确认走 dispatch 按 tag/名字分流")
    return out


def check_civil_swap() -> tuple[str, list[str], bool]:
    bad = []
    for phase, tag, give in (("start", "KitCivilSpit", "give_demon_spit"),
                             ("end", "KitCivilDemonSpit", "give_spit")):
        name = "skill/civil/demon_" + phase
        lines = _body("kitpvp:" + name).splitlines()
        take = ("execute store result score @s kitpvp.tmp run clear @s "
                f"minecraft:splash_potion{{{tag}:1b}} 3")
        grants = [f"execute if score @s kitpvp.tmp matches {i}.. run function kitpvp:skill/civil/{give}"
                  for i in range(1, 4)]
        swap = [s for s in lines if not s.startswith("#") and
                (tag in s or s.endswith(f"function kitpvp:skill/civil/{give}"))]
        if swap != [take, *grants]:
            bad.append(f"{name}: 先移除至多 3 瓶 {tag}，再按实际移除量发放")
    return "文明小子变身和还原按实际消耗等量换药", bad, True


# --------------------------------------------------------------------------
# 9) 1.12 旧物品 id（1.13 拍平后改名/不存在）会让整份函数静默不加载
# --------------------------------------------------------------------------
LEGACY_ITEMS = {
    "minecraft:firework_charge": "minecraft:firework_star",
    "minecraft:red_flower": "minecraft:poppy（或 blue_orchid / allium …）",
    "minecraft:yellow_flower": "minecraft:dandelion",
    "minecraft:wool": "minecraft:white_wool",
    "minecraft:carpet": "minecraft:white_carpet",
    "minecraft:dye": "minecraft:ink_sac / bone_meal / …（按颜色）",
    "minecraft:cooked_fish": "minecraft:cooked_cod",
    "minecraft:fish": "minecraft:cod / salmon",
    "minecraft:armor_stand_spawn_egg": "不存在，换别的蛋",
    "minecraft:giant_spawn_egg": "不存在",
    "minecraft:ender_dragon_spawn_egg": "不存在",
}


_EXEC_TYPO = re.compile(
    r"^execute\s+(?:id|iff|ifff|unles|unlesss|ass|attt|positioneddd)\b"
)


def check_execute_syntax() -> tuple[str, list[str], bool]:
    """抓 `execute` 子命令的手滑拼写（拼错 = 整份函数加载失败、静默不生效）。

    实例：2026-11-29 `tick/kits_a` 里把 `if entity` 写成 `id entity`，
    整份 kits_a 加载失败 → 箭清理 / 刺客解除隐身 / 海盗装填检测 全部静默停摆。
    """
    bad: list[str] = []
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            if _EXEC_TYPO.match(s):
                bad.append(f"{rel}:{n}  execute 子命令拼写可疑: {s[:60]}")
    return "execute 子命令拼写合法（id/iff/unles 这类会让整份函数失效）", bad, True


SPAWN_AFTER_TP = ("kitpvp:skill/venus/dog_follow", "kitpvp:skill/pluto/enter_map")


def check_spawn_after_teleport() -> tuple[str, list[str], bool]:
    """开局生成宠物/分身必须排在 `map/distribute`（传送）之后。

    这些实体是在玩家落点召唤的（`at @s`）。若排在传送之前，
    生成出来的分身会留在**大厅**，随后玩家被 tp 走 → 分身落在未加载区块里，
    表现为"进图就没有分身/鹦鹉"，甚至触发"分身丢失 ⇒ 判死"。
    """
    bad: list[str] = []
    p = FUNCS / "game" / "start_impl.mcfunction"
    if not p.exists():
        return "开局生成排在地图传送之后", bad, True
    lines = p.read_text(encoding="utf-8").splitlines()
    idx = {}
    for i, line in enumerate(lines, 1):
        s = line.strip()
        if s.startswith("#"):
            continue
        for fn in ("kitpvp:map/distribute",) + SPAWN_AFTER_TP:
            if fn in s and fn not in idx:
                idx[fn] = i
    if "kitpvp:map/distribute" not in idx:
        bad.append("start_impl 里找不到 map/distribute")
        return "开局生成排在地图传送之后", bad, True
    tp_at = idx["kitpvp:map/distribute"]
    for fn in SPAWN_AFTER_TP:
        if fn in idx and idx[fn] < tp_at:
            bad.append(f"start_impl 第 {idx[fn]} 行 {fn} 早于第 {tp_at} 行的 map/distribute（会生成在大厅）")
    return "开局生成（狗/鹦鹉）排在地图传送之后", bad, True


_SEL_BARE = re.compile(r"@[aersp]\[([^\]]*)\]")


def _fold_braces(s: str) -> str:
    """把 {...}（NBT / scores）整体折叠成 {}，避免里面的逗号把选择器参数切碎。"""
    prev = None
    while prev != s:
        prev = s
        s = re.sub(r"\{[^{}]*\}", "{}", s)
    return s


def check_selector_syntax() -> tuple[str, list[str], bool]:
    """抓「选择器里出现裸词」的错写（如 `@e[marker,tag=x]`，应为 `type=marker`）。

    这类错会让**整份函数静默不加载**（2026-11-30：`player/spawn_anchor` 就是这样废掉的
    ——重生兜底一起失灵，且 check.py 当时查不出）。
    """
    bad: list[str] = []
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            for m in _SEL_BARE.finditer(s):
                inner = _fold_braces(m.group(1))
                for tok in inner.split(","):
                    tok = tok.strip()
                    # 只认「纯小写字母/下划线」的裸词（= 忘写 key=）；含 {} : " 的碎片一律跳过
                    if tok and re.fullmatch(r"[a-z_]+", tok):
                        bad.append(f"{rel}:{n}  选择器裸词 `{tok}`（应写 key=value）: {s[:70]}")
                        break
    return "选择器参数都是 key=value（裸词会让整份函数不加载）", bad, True


def check_legacy_items() -> tuple[str, list[str], bool]:
    bad: list[str] = []
    pats = [(old, new, re.compile(re.escape(old) + r"(?!\w)")) for old, new in LEGACY_ITEMS.items()]
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            for old, new, rx in pats:
                if rx.search(s):
                    bad.append(f"{rel}:{n}  用了 1.12 旧物品 id {old} → 应写 {new}")
    return "没有 1.12 旧物品 id（会让整份函数不加载）", bad, True


def check_kit_gamemode() -> tuple[str, list[str], bool]:
    lines = _body("kitpvp:util/clear_player").splitlines()
    changes = [s for s in lines if not s.startswith("#") and "gamemode adventure" in s]
    bad = []
    if not changes or any("unless score #state kitpvp.game matches 1" not in s for s in changes):
        bad.append("util/clear_player: 只有对局外才能切回冒险模式，请检查 #state")
    return "换职业时按对局状态保留游戏模式", bad, True


_SCORE_NO_OBJ = re.compile(r"\bif score (\S+) (matches|>=|<=|==|=|>|<)\s")


def check_score_objective() -> tuple[str, list[str], bool]:
    """抓 `if score <目标> matches ...` 漏写 objective 的写法。

    1.20.1 必须是 `if score <目标> <objective> matches <范围>`（或 `= <另一个目标> <objective>`）。
    漏掉 objective 会让**整份函数静默不加载**。
    实例：2026-12-01 `skill/book15/sw_*` 写成 `execute if score #sw_ok matches 1` →
    5 个剑附魔函数全部加载失败，升级时剑附魔完全无效。
    """
    bad: list[str] = []
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            m = _SCORE_NO_OBJ.search(s)
            if m:
                bad.append(f"{rel}:{n}  `if score {m.group(1)} {m.group(2)}` 缺 objective: {s[:70]}")
    return "if score 都带了 objective（漏写会让整份函数不加载）", bad, True



_EMPTY_RUN = re.compile(r"\brun\s*$")


def check_empty_run() -> tuple[str, list[str], bool]:
    """抓 `execute ... run` 后面没内容的行（整份函数静默不加载）。

    实例：2026-12-01 `tainted_enchanter/pull_jackpot` 改 effect 组合时留下 `... run `，
    pull 中奖时整条链失效。
    """
    bad: list[str] = []
    for p, rel in _iter_mc():
        for n, line in enumerate(_read(p), 1):
            s = line.strip()
            if s.startswith("#"):
                continue
            if _EMPTY_RUN.search(s):
                bad.append(f"{rel}:{n}  `run` 后面为空: {s[:60]}")
    return "没有空的 run（空 run 会让整份函数不加载）", bad, True

def check_restore_cleanup() -> tuple[str, list[str], bool]:
    bad = []
    dispatch = _body("kitpvp:map/restore").replace(
        "function kitpvp:map/dispatch_restore", _body("kitpvp:map/dispatch_restore"))
    sweep = _body("kitpvp:map/clear_drops")
    routes = re.findall(r"kitpvp\.map matches (\d+) run function kitpvp:map/(\w+)/restore", dispatch)
    if not routes or dispatch.rfind("function kitpvp:map/clear_drops") < dispatch.rfind("/restore"):
        bad.append("map/restore: 必须在地图复原后清掉落物")
    for mid, name in routes:
        body = _body(f"kitpvp:map/{name}/restore")
        if re.search(r"^kill @e\[x=", body, re.M):
            bad.append(f"{name}: 区域清场未排除玩家")
        positions = re.findall(r"^place template \S+ (-?\d+) -?\d+ (-?\d+)", body, re.M)
        if not positions:
            bad.append(f"{name}: 缺少模板坐标")
            continue
        xs, zs = zip(*[(int(x), int(z)) for x, z in positions])
        # 模板边长 48，选择器 dx/dz 含起点，左右各留两格。
        box = (f"x={min(xs)-2},y=-64,z={min(zs)-2},"
               f"dx={max(xs)-min(xs)+51},dy=383,dz={max(zs)-min(zs)+51}")
        if f"matches {mid} run kill @e[type=#kitpvp:round_drops,{box}]" not in sweep:
            bad.append(f"{name}: 掉落物清场范围与模板不符，预期 {box}")
    return "地图复原后按模板范围清掉落物", bad, True


def check_registry():
    import kit_registry
    try:
        errors = kit_registry.check(kit_registry.read())
    except (OSError, ValueError) as error:
        errors = [str(error)]
    return "职业注册表、菜单和生成文件一致", errors, True


def check_map_registry():
    import map_registry
    try:
        errors = map_registry.check(map_registry.read())
    except (OSError, ValueError) as error:
        errors = [str(error)]
    return "地图注册表、菜单、挂画和出生点一致", errors, True


def check_usage_sync():
    load = _body("kitpvp:load")
    expected = set(re.findall(r"objectives add kitpvp\.(\w+)_last\b", load))
    sources = {"archer_shot": "archer_shot", "trap_float": "trap_jump_used", "rocket": "trap_jump_used"}
    commands = [line.strip() for line in _body("kitpvp:player/sync_usage").splitlines()
                if line.strip() and not line.startswith("#")]
    wanted = {f"scoreboard players operation @s kitpvp.{name}_last = @s kitpvp.{sources.get(name, name+'_used')}"
              for name in expected}
    bad = sorted(wanted.symmetric_difference(commands))
    if len(commands) != len(set(commands)):
        bad.append("player/sync_usage 重复同步")
    if "tag @a remove kitpvp.joined" not in load or re.search(r"@a kitpvp\.\w+_last\b", load):
        bad.append("重载应由 player/join 按玩家同步使用次数")
    for rel in ("player/join", "util/clear_player"):
        body = _body("kitpvp:" + rel)
        if body.splitlines().count("function kitpvp:player/sync_usage") != 1 or "_last =" in body:
            bad.append(f"{rel} 应统一调用 player/sync_usage")
    return "玩家技能快照与计分板一致", bad, True


def check_hud_release():
    bad = []
    for rel in ("player/join", "player/eliminate", "util/clear_player"):
        if "function kitpvp:player/release_hud" not in _body("kitpvp:" + rel).splitlines():
            bad.append(f"{rel} 未释放 HUD")
    release = _body("kitpvp:player/release_hud")
    groups = {"burger": ("burger_hud_",), "ench": ("ench_s", "ench_a", "li_s"), "bk": ("bk_s",)}
    for group, bars in groups.items():
        prefix = f"execute if score @s kitpvp.{group}_slot matches "
        unbind = f"kitpvp:player/unbind_{group}"
        call = prefix + "1..8 run function " + unbind
        reset = f"scoreboard players set @s kitpvp.{group}_slot 0"
        if call not in release or release.find(reset) < release.find(call):
            bad.append(f"{group} 需要先解绑再归零")
        lines = _body(unbind).splitlines()
        for bar in bars:
            for slot in range(1, 9):
                if f"{prefix}{slot} run bossbar set kitpvp:{bar}{slot} players" not in lines:
                    bad.append(f"{bar}{slot} 缺少对应解绑命令")
    return "淘汰和换职业时按旧槽解绑 HUD", bad, True


def check_bomb_stock():
    """只检查开局发满且会补给的炸弹。表职业的一次性核弹除外。"""
    bad = []
    for key, types in (("bomber", ("small", "big", "track", "fake")),
                       ("tainted_bomber", ("big", "track", "nuke"))):
        kit = (FUNCS / "kit" / (key + ".mcfunction")).read_text(encoding="utf8")
        for kind in types:
            path = FUNCS / "skill" / key / f"refill_{kind}.mcfunction"
            give = f"function kitpvp:skill/bomber/give_{kind}"
            count = kit.splitlines().count(give)
            match = re.search(r"kitpvp\.tmp matches \.\.(\d+) run " + re.escape(give),
                              path.read_text(encoding="utf8"))
            if not match or count != int(match[1]) + 1:
                bad.append(f"{key}/{kind} 开局 {count} 枚，请核对 {path.name}")
    return "表里炸弹兵开局数量与补给上限一致", bad, True


ALL_FATAL = [
    check_bomb_stock,
    check_hud_release,
    check_usage_sync,
    check_registry,
    check_map_registry,
    check_restore_cleanup,
    check_cooldown_feedback,
    check_snapshot,
    check_kit_gate,
    check_slow_lanes,
    _check_kit_sync_impl,
    check_random_pools,
    check_teams,
    check_bossbars,
    check_objective_refs,
    check_matches_comma,
    check_civil_swap,
    check_legacy_items,
    check_execute_syntax,
    check_spawn_after_teleport,
    check_selector_syntax,
    check_score_objective,
    check_kit_gamemode,
    check_empty_run,
]


def run() -> list[tuple[str, list[str], bool]]:
    return [fn() for fn in ALL_FATAL]


if __name__ == "__main__":
    total = 0
    for title, problems, fatal in run():
        if problems:
            total += len(problems)
            print(f"[FAIL] {title} ({len(problems)})")
            for x in problems:
                print("   " + x)
        else:
            print(f"[OK] {title}")
    hints = hints_shared_eggs()
    if hints:
        print(f"\n[提示] 共用刷怪蛋 {len(hints)} 组（非致命，人工确认已分流）:")
        for h in hints:
            print("   " + h)
    print("\n不变量问题总数:", total)
    raise SystemExit(1 if total else 0)
