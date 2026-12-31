"""Local wave designer for the pve/arena1 branch. No writes to src."""
import io
import json
import re
import webbrowser
import zipfile
from pathlib import Path
from http.server import BaseHTTPRequestHandler, HTTPServer
from nbt_tool import read_nbt

ROOT = Path(__file__).resolve().parents[1]
PVE = ROOT / "src/data/kitpvp/functions/pve"


def read(name):
    return (PVE / (name + ".mcfunction")).read_text(encoding="utf8")


EXTRA = {
    "stone": ("石锄农民", "第一名石锄出场约 6 秒后召木锄，之后每 12 秒随机一名石锄带兵。"),
    "wood": ("木锄农民", "12 血，木锄和皮革胸甲。"),
    "ghost_minion": ("幽灵 · 阴兵", "5 血阴兵，不加入玩家队伍。"),
    "turret": ("里弓箭手 · 炮台", "原地射击，注意视线。"),
    "trap_worm": ("陷阱虫", "直接召唤蠹虫，不需要陷阱触发。"),
    "zombie_iron_armor": ("铁套僵尸", "全套铁甲。"),
    "zombie_iron_helmet": ("铁头盔僵尸", "仅戴铁头盔。"),
    "burger_beast": ("汉堡兽 · 20 秒", "抗性 V，20 秒后自动退场。适合生存波。"),
    "bomber_small": ("小炸弹", "半径 1，瞬爆。建议先预警。"),
    "bomber_big": ("炸弹兵 · 大炸弹", "半径 2，10 刻引信。"),
    "bomber_track": ("炸弹兵 · 跟踪炸弹", "120 刻引信，只统计炸弹，骑手到期清理。"),
    "bomber_fake": ("假核弹", "100 刻引信，爆炸半径 0，仅向参赛者预警。"),
    "venus_bomb": ("金星 · 自爆模块", "半径 3，瞬爆。建议先预警。"),
}
for kind, label in zip("zombie skeleton creeper vindicator witch vex blaze".split(),
                       "僵尸 骷髅 苦力怕 卫道士 女巫 恼鬼 烈焰人".split()):
    EXTRA["tainted_tamer_"+kind] = ("里驯兽师 · "+label, "沿用里驯兽师的仆从配置，作为敌方独立单位出场。")


def extra_commands(key):
    """Copy only the original summon NBT. Never run player/team callbacks."""
    if key in ("stone", "wood"):
        return ["function kitpvp:pve/mob/"+key]
    source = read("../summon/"+key)
    summon, = [s for s in source.splitlines() if s.startswith("summon ")]
    tags = ['Tags:["kitpvp.pve_mob"]']
    ttl = 0
    if key == "burger_beast":
        tags = ['Tags:["kitpvp.pve_mob","kitpvp.arena_timed","kitpvp.arena_new"]']
        ttl = 400
    elif key == "bomber_track":
        tags.append('Tags:["kitpvp.wave_unit","kitpvp.arena_timed","kitpvp.arena_new"]')
        ttl = 120
    pattern = r"Tags:\[[^\]]+\]"
    if len(re.findall(pattern, summon)) != len(tags):
        raise ValueError("召唤物结构变化，请检查 "+key)
    cmds = [re.sub(pattern, lambda _: tags.pop(0), summon)]
    if key == "burger_beast":
        cmds.extend(s.replace("tag=kitpvp.burger_beast", "tag=kitpvp.arena_new")
                    for s in source.splitlines() if s.startswith("effect give "))
    if ttl:
        cmds += [f"scoreboard players set @e[tag=kitpvp.arena_new] kitpvp.game {ttl}",
                 "tag @e[tag=kitpvp.arena_new] remove kitpvp.arena_new"]
    if key == "bomber_fake":
        cmds.extend(s.replace("@a", "@a[tag=kitpvp.in_pve]")
                    for s in read("../summon/bomber_nuke_warn").splitlines()
                    if s.startswith(("tellraw ", "execute ")))
    return cmds


VANILLA = dict(zip(
    "husk stray drowned wither_skeleton spider cave_spider slime magma_cube silverfish endermite creeper witch blaze guardian pillager vindicator ravager vex piglin_brute hoglin shulker".split(),
    "尸壳 流浪者 溺尸 凋灵骷髅 蜘蛛 洞穴蜘蛛 史莱姆 岩浆怪 蠹虫 末影螨 苦力怕 女巫 烈焰人 守卫者 掠夺者 卫道士 劫掠兽 恼鬼 猪灵蛮兵 疣猪兽 潜影贝".split()))
EFFECTS = "speed slowness strength weakness resistance regeneration poison wither glowing invisibility fire_resistance absorption".split()
SPECIAL = {
    "dry_hydrator": ("姆巴佩 · 不放水", "保留法国队装备和速度 II，死亡不生成水源。"),
    "test_bee": ("大蜜蜂", "测试分支变体。10 血，抗性 I，10 格内的参赛者受到缓慢 II 和挖掘疲劳 III。"),
    "test_campfire": ("篝火", "测试分支变体。菌光体骷髅，抗性 II，受击时燃烧 5 秒。"),
}


def custom_unit(key):
    if key == "dry_hydrator":
        source = read("../summon/earth_hydrator")
        line = next(s for s in source.splitlines() if s.startswith("summon minecraft:zombie "))
        line = re.sub(r"Tags:\[[^\]]+\]", 'Tags:["kitpvp.pve_mob","kitpvp.dry_new"]', line, count=1)
        return [line, "effect give @e[tag=kitpvp.dry_new] minecraft:speed infinite 1 true",
                "tag @e[tag=kitpvp.dry_new] remove kitpvp.dry_new"]
    if key in SPECIAL:
        bee = key == "test_bee"
        kind = "bee" if bee else "skeleton"
        props = ('CannotEnterHiveTicks:999999' if bee else
                 'ArmorItems:[{},{},{},{id:"minecraft:shroomlight",Count:1b}],HandItems:[{id:"minecraft:bow",Count:1b},{}]')
        return [f'summon minecraft:{kind} ~ ~ ~ {{Tags:["kitpvp.pve_mob","kitpvp.{key}","kitpvp.special_new"],PersistenceRequired:1b,{props}}}',
                f'effect give @e[tag=kitpvp.special_new] minecraft:resistance infinite {0 if bee else 1} true',
                "tag @e[tag=kitpvp.special_new] remove kitpvp.special_new"]
    kind = key[8:]
    gear = dict(stray="bow", wither_skeleton="stone_sword", pillager="crossbow", piglin_brute="golden_axe", vindicator="iron_axe")
    props = ',IsImmuneToZombification:1b' if kind in ("hoglin","piglin_brute") else ""
    if kind in ("slime", "magma_cube"):
        props += ",Size:0"
    if kind in gear:
        props += ',HandItems:[{id:"minecraft:'+gear[kind]+'",Count:1b},{}]'
    return ['summon minecraft:'+kind+' ~ ~ ~ {Tags:["kitpvp.pve_mob"],PersistenceRequired:1b'+props+'}']


def limit_seconds(w):
    last = max((g["delay"] + (g["count"]-1)*g["gap"] for g in w["groups"]), default=0)
    return w.get("limit", max(180, (max(last, w["value"] if w["rule"]=="time" else 0)+19)//20+30))


def catalog():
    mobs = {}
    names = "僵尸 骷髅 板砖哥 大炸弹 斧头哥 发射器 可疑草丛 起义领袖·小 首领·起义领袖".split()
    for i, key in re.findall(r"matches (\d+) run function kitpvp:pve/mob/(\w+)", read("mob_dispatch")):
        mobs[key] = [names[int(i)-1], read("mob/"+key).splitlines()[0].lstrip("# ")]
    guide = (ROOT / "ai-content/arena1-wave-guide.md").read_text(encoding="utf8")
    for i, name, key, desc, note in re.findall(r"\|(\d+)\|\[(.*?)\]\(.*?/summon/(\w+).mcfunction\)\|([^|]+)\|([^|]+)\|", guide):
        mobs[key] = [f"{i} · {name}", desc+"。"+note]
    assert len(mobs) == 44
    for key, info in EXTRA.items():
        mobs[key] = info
    mobs.update(SPECIAL)
    mobs.update({"vanilla_"+k: (name, "原版生物，可单独调整生命值和效果。") for k, name in VANILLA.items()})
    return mobs


MOBS = catalog()
_, root = read_nbt(ROOT / "map_sources/trial_arena1-0c3011d3.nbt")
palette = [a["Name"][1].split(":")[-1] for a in root["palette"][1].items]
blocks = {tuple(a["pos"][1].items): palette[a["state"][1]] for a in root["blocks"][1].items}
cells = {}
for z in range(18):
    for x in range(24):
        floor = blocks.get((x, 2, z), "air")
        clear = all(blocks.get((x, y, z), "air") in ("air", "light") for y in (3, 4, 5))
        cells[f"{x+992},{z+992}"] = [floor, clear and 2 <= x <= 16 and 1 <= z <= 15
                                    and floor != "air" and not (6 <= x <= 10 and 6 <= z <= 10)]


def original():
    points = re.findall(r"positioned (\d+) 50 (\d+)", read("spawn_one"))
    waves = []
    for i in range(1, 9):
        body = read(f"wave/{i}")
        title = re.search(r'第 \d+ 波：(.*?)"', body)[1]
        groups = []
        j = 0
        for line in body.splitlines():
            if line.startswith("scoreboard players set #pve_type"):
                key = list(MOBS)[int(line.split()[-1])-1]
            if line == "function kitpvp:pve/spawn_one":
                pos = ",".join(points[j % len(points)])
                if pos == "1006,995":  # Cobblestone wall at foot level.
                    pos = "1005,995"
                groups.append(dict(pos=pos, mob=key, count=1, delay=0, gap=0, target=False))
                j += 1
        waves.append(dict(name=title, groups=groups, rule="clear", value=0, rest=300, warn=0))
    return waves


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


def validate(waves, draft=False):
    check(type(waves) is list and 1 <= len(waves) <= 64, "需要 1–64 波")
    for i, w in enumerate(waves, 1):
        def number(n, low=0, high=72000):
            check(type(n) is int and low <= n <= high, f"第 {i} 波需要 {low}–{high} 的整数")
        check(type(w["name"]) is str and len(w["name"]) <= 40 and (draft or w["name"].strip()), f"检查第 {i} 波名称")
        check(w["rule"] in ("clear", "time", "left", "target"), "未知条件")
        number(w["rest"])
        number(w["warn"], 0, 600)
        number(w["value"], int(not draft and w["rule"] == "time"))
        groups = w["groups"]
        check(type(groups) is list and int(not draft) <= len(groups) <= 128, f"第 {i} 波需要 1–128 组")
        last = total = 0
        for g in groups:
            check(g["mob"] in MOBS and cells[g["pos"]][1] and type(g["target"]) is bool, f"第 {i} 波点位或生灵无效")
            number(g["count"], 1, 64)
            number(g["delay"])
            number(g["gap"])
            number(g.get("hp", 0), 0, 1024)
            effects = g.get("effects", [])
            check(type(effects) is list and len(effects) <= len(EFFECTS), "效果列表无效")
            seen = set()
            for e in effects:
                check(e["id"] in EFFECTS and e["id"] not in seen, f"第 {i} 波效果无效或重复")
                seen.add(e["id"])
                number(e["level"], 1, 10)
                number(e["seconds"], 0, 7200)
            total += g["count"]
            last = max(last, g["delay"] + g["gap"]*(g["count"]-1))
        number(limit_seconds(w), 1, 7200)
        if draft:
            continue
        check(limit_seconds(w)*20 > last and (w["rule"] != "time" or limit_seconds(w)*20 >= w["value"]), f"第 {i} 波限时不足")
        check(total <= 256, f"第 {i} 波超过 256 只")
        check(w["rule"] != "time" or w["value"] > last, f"第 {i} 波计时须晚于最后一次出怪")
        check(w["rule"] != "target" or any(g["target"] for g in groups), f"请标记第 {i} 波的目标组")


def compile_pack(waves):
    validate(waves)
    n = len(waves)
    files = {}
    def put(path, lines):
        files[f"data/kitpvp/functions/pve/{path}.mcfunction"] = "\n".join(lines)+"\n"

    start = ["scoreboard players add #pve_wave kitpvp.game 1", "scoreboard players set #pve kitpvp.game 1",
             "scoreboard players set #elapsed kitpvp.game 0", "tag @e[tag=kitpvp.wave_goal] remove kitpvp.wave_goal"]
    dispatch = []
    for i, w in enumerate(waves, 1):
        match = f"execute if score #pve_wave kitpvp.game matches {i} run "
        text = json.dumps({"text":f"第 {i} 波 · "+w["name"], "color":"gold"}, ensure_ascii=False)
        start.append(match+"tellraw @a[tag=kitpvp.in_pve] "+text)
        start.append(match+f"scoreboard players set #wave_limit kitpvp.game {limit_seconds(w)*20+w['warn']}")
        dispatch.append(match+f"function kitpvp:pve/script/{i}")
        events = []
        last = 0
        for idx, g in enumerate(w["groups"]):
            x,z = map(int, g["pos"].split(","))
            key = g["mob"]
            spot = f"positioned {x+.5} 50 {z+.5}"
            fn = ("summon/" if key.startswith("earth_") else "pve/mob/")+key
            path = "unit/"+key+("_goal" if g["target"] else "")
            unit = extra_commands(key) if key in EXTRA else ["function kitpvp:"+fn]
            if key in SPECIAL or key.startswith("vanilla_"):
                unit = custom_unit(key)
            if key.startswith("earth_"):
                unit = ["function kitpvp:pve/earth/before", *unit, "function kitpvp:pve/earth/after"]
            if g.get("hp") or g.get("effects") or g["target"]:
                path = f"custom/{i}_{idx}"
                unit.insert(0, "tag @e[tag=kitpvp.pve_mob] add kitpvp.was_here")
                new = "@e[tag=kitpvp.pve_mob,tag=!kitpvp.was_here]"
                if g["target"]:
                    unit.append(f"tag {new} add kitpvp.wave_goal")
                if g.get("hp"):
                    hp = g["hp"]
                    unit += [f"execute as {new} run attribute @s minecraft:generic.max_health base set {hp}",
                             f"execute as {new} run data merge entity @s {{Health:{hp}f}}"]
                for effect in g.get("effects", []):
                    duration = effect["seconds"] or "infinite"
                    unit.append(f"effect give {new} minecraft:{effect['id']} {duration} {effect['level']-1} true")
                unit.append("tag @e[tag=kitpvp.was_here] remove kitpvp.was_here")
            put(path, unit)
            for j in range(g["count"]):
                t = g["delay"]+j*g["gap"]
                last = max(last,t)
                at = "execute if score #elapsed kitpvp.game matches "
                if w["warn"]:
                    events.append(f"{at}{t} {spot} run particle minecraft:flame ~ ~0.2 ~ 0.35 0.1 0.35 0.01 20 force @a[tag=kitpvp.in_pve]")
                events.append(f"{at}{t+w['warn']} {spot} run function kitpvp:pve/{path}")
        if w["rule"] == "target":
            events += ["scoreboard players set #pve_left kitpvp.game 0",
                       "execute as @e[tag=kitpvp.wave_goal] run scoreboard players add #pve_left kitpvp.game 1"]
        else:
            events.append("function kitpvp:pve/count")
        ready = f"execute if score #elapsed kitpvp.game matches {last+w['warn']}.. "
        if w["rule"] == "time":
            ready = f"execute if score #elapsed kitpvp.game matches {w['value']+w['warn']}.. "
        elif w["rule"] == "target":
            ready += "unless entity @e[tag=kitpvp.wave_goal] "
        else:
            ready += "if score #pve_left kitpvp.game matches .."+str(w["value"] if w["rule"] == "left" else 0)+" "
        put(f"script/{i}", events+[ready+f"run function kitpvp:pve/finish/{i}"])
        finish = ["function kitpvp:pve/win"] if i == n else [
            "scoreboard players set #pve kitpvp.game 2", f"scoreboard players set #pve_timer kitpvp.game {w['rest']}"]
        # 目标波中的非目标潜影贝只负责本波干扰，过关时连同飞行中的潜影弹一起回收。
        if w["rule"] == "target" and any(g["mob"] == "vanilla_shulker" and not g["target"] for g in w["groups"]):
            finish.insert(0, "function kitpvp:pve/clear_shells")
        if i == 1:
            finish.insert(0, "execute as @a[tag=kitpvp.in_pve] run advancement grant @s only kitpvp:profile/ev/pve_wave1")
        if i < n and w["rule"] == "clear":
            finish.extend("execute as "+line.split(" as ",1)[1] for line in read("wave_clear").splitlines()
                          if "run playsound " in line and " as @a" in line)
        put(f"finish/{i}", finish)
    put("wave_start", start+["execute as @a[tag=kitpvp.in_pve] at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.5 1.6"])
    put("advance",dispatch+[
        "execute if score #pve kitpvp.game matches 1 if score #elapsed kitpvp.game >= #wave_limit kitpvp.game run function kitpvp:pve/timeout",
        "scoreboard players operation #seconds kitpvp.game = #wave_limit kitpvp.game",
        "scoreboard players operation #seconds kitpvp.game -= #elapsed kitpvp.game",
        "function kitpvp:pve/seconds",
        "scoreboard players add #elapsed kitpvp.game 1"])
    tick = read("tick").replace("run function kitpvp:pve/count","run function kitpvp:pve/advance")
    lines = [s for s in tick.splitlines() if "pve/wave_clear" not in s and "pve/base_clock" not in s and not s.startswith("#")]
    defeat = next(s for s in lines if "pve/lose" in s)
    put("tick",[defeat]+[s for s in lines if s != defeat])
    put("lose", [s for s in read("lose").splitlines() if "subtitle" not in s and "pve/end" not in s]+[
        'title @a[tag=kitpvp.in_pve] subtitle [{"text":"止步第 "},{"score":{"name":"#pve_wave","objective":"kitpvp.game"}},{"text":" 波"}]',
        "function kitpvp:pve/end"])
    put("start_go",read("start_go").replace("pve max 8",f"pve max {n}").splitlines())
    put("win",read("win").replace("八波全清","挑战完成").splitlines())
    hud = [s.replace("/ 8 波",f"/ {n} 波") for s in read("hud").splitlines() if "if score #pve_wave" not in s]
    put("hud",hud+["execute if score #pve kitpvp.game matches 1 store result bossbar kitpvp:pve value run scoreboard players get #pve_wave kitpvp.game"])
    data = io.BytesIO()
    with zipfile.ZipFile(data,"w",zipfile.ZIP_DEFLATED) as archive:
        archive.writestr("pack.mcmeta",json.dumps({"pack":{"pack_format":15,"description":"Arena I / Wave override"}}))
        archive.writestr("waves.json",json.dumps(waves,ensure_ascii=False,indent=2))
        for path, content in files.items():
            archive.writestr(path,content)
    return data.getvalue()


def icons():
    """Use item sprites from an installed Java 1.20 client, without a network request."""
    cached = Path(__file__).with_name("arena_icons.json")
    if cached.exists():
        return json.loads(cached.read_text(encoding="utf8"))
    import base64
    import os
    names = """rotten_flesh bone brick gunpowder iron_axe dispenser wheat wooden_hoe golden_hoe
    iron_sword bow enchanted_book white_dye brick fire_charge diamond_axe oak_sapling leather_helmet
    tnt compass flint arrow stone_hoe feather golden_sword ender_eye fishing_rod trident oak_boat
    redstone repeater grass_block crossbow target clock ender_pearl water_bucket minecart potion
    glass_bottle leather_boots blaze_rod book saddle stone_hoe wooden_hoe iron_sword bow flint
    iron_chestplate iron_helmet cooked_beef firework_star fire_charge compass paper gunpowder
    rotten_flesh bone gunpowder iron_axe glass_bottle iron_sword blaze_rod
    leather_boots honeycomb campfire sand tipped_arrow trident stone_sword spider_eye fermented_spider_eye
    slime_ball magma_cream flint ender_pearl gunpowder potion blaze_powder prismarine_shard crossbow
    iron_axe saddle iron_sword golden_axe porkchop shulker_shell""".split()
    assert len(names) == len(MOBS)
    roots = [Path(os.environ.get("MC_HOME", Path.home()/".minecraft")),
             Path(os.getenv("APPDATA", "."))/".minecraft", Path("D:/Minecraft/.minecraft")]
    jars = [p for root in roots for p in (root/"versions").glob("1.20.1*/*.jar")]
    result = {}
    for jar in jars:
        if not zipfile.is_zipfile(jar):
            continue
        with zipfile.ZipFile(jar) as z:
            assets = set(z.namelist())
            for key, name in zip(MOBS, names):
                for folder, texture in (("item",name),("block",name),("block",name+"_front"),
                                        ("block",name+"_side"),("item","emerald")):
                    path = f"assets/minecraft/textures/{folder}/{texture}.png"
                    if path in assets:
                        result[key] = "data:image/png;base64,"+base64.b64encode(z.read(path)).decode()
                        break
        if result:
            break
    return result


class Editor(BaseHTTPRequestHandler):
    def send(self, content, mime, code=200):
        self.send_response(code)
        self.send_header("Content-Type",mime)
        self.send_header("Content-Length",str(len(content)))
        self.send_header("X-Frame-Options","DENY")
        self.end_headers()
        self.wfile.write(content)

    def do_GET(self):
        if self.path != "/":
            return self.send_error(404)
        page = Path(__file__).with_suffix(".html").read_text(encoding="utf8")
        payload = json.dumps([MOBS,cells,original(),icons(),EFFECTS],ensure_ascii=False).replace("</","<\\/")
        self.send(page.replace("/*DATA*/",payload).encode(),"text/html;charset=utf-8")

    def do_POST(self):
        if self.headers.get("Origin") != self.server.url or self.path not in ("/validate","/pack"):
            return self.send_error(403)
        try:
            size = int(self.headers["Content-Length"])
            check(0<size<=2000000,"文件过大")
            waves = json.loads(self.rfile.read(size))
            validate(waves, draft=True)
            self.send(compile_pack(waves) if self.path=="/pack" else b"OK","application/octet-stream")
        except (ValueError, TypeError, KeyError, RecursionError) as e:
            self.send(str(e).encode(),"text/plain;charset=utf-8",400)


if __name__ == "__main__":
    with HTTPServer(("127.0.0.1",0),Editor) as server:
        server.url = "http://127.0.0.1:%d"%server.server_port
        print(server.url, flush=True)
        webbrowser.open(server.url)
        server.serve_forever()
