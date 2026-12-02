#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""生成「药剂师魂石」的随机药水池：skill/soul/potion_roll.mcfunction。

魂石会把 **表药剂师 / 里药剂师 / 混沌药剂师** 三个职业全部药水（喷溅 + 秘药）
拼成一个大池子，每位玩家用魂石时随机抽 2 瓶。本工具把这三个职业的 give_* 原样
搬进池子，只在 NBT 最前面多插一个 `KitSoulPotion:1b`（到期按它 clear），
保证外观 / 效果 / 颜色与职业本体逐字一致。

用法：
    python tools/gen_soul_potions.py          # 重新生成
    python tools/gen_soul_potions.py --check   # 只报告是否与源文件一致
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FUNCS = ROOT / "src/data/kitpvp/functions"
TARGET = FUNCS / "skill/soul/potion_roll.mcfunction"

# (子系统目录, give_函数名) —— 顺序即池子编号 0..19，改动会改变抽取分布，勿随意挪动
POOL = [
    ("alchemist", "give_speed"),                    # 0 表·迅捷药剂（喷溅）
    ("alchemist", "give_regen"),                    # 1 表·再生药剂
    ("alchemist", "give_jump"),                     # 2 表·跳跃药剂
    ("alchemist", "give_invis"),                    # 3 表·隐匿药剂
    ("alchemist", "give_elixir_fire_res"),          # 4 表·抗火药水（饮用）
    ("alchemist", "give_elixir_strength"),          # 5 表·力量药水
    ("alchemist", "give_elixir_slow_fall"),         # 6 表·缓降药水
    ("alchemist", "give_elixir_turtle"),            # 7 表·神龟药水
    ("tainted_alchemist", "give_weak"),             # 8 里·虚弱药水
    ("tainted_alchemist", "give_slow"),             # 9 里·缓慢药水
    ("tainted_alchemist", "give_hurt"),             # 10 里·伤害药水
    ("tainted_alchemist", "give_elixir_poison"),    # 11 里·剧毒药水
    ("tainted_alchemist", "give_elixir_wither"),    # 12 里·凋零药水
    ("tainted_alchemist", "give_elixir_jump"),      # 13 里·跳跃太高药水
    ("chaos_alchemist", "give_ipecac"),             # 14 混·吐根酊
    ("chaos_alchemist", "give_relaxant"),           # 15 混·肌肉松弛剂
    ("chaos_alchemist", "give_adrenaline"),         # 16 混·肾上腺素
    ("chaos_alchemist", "give_elixir_amphetamine"), # 17 混·苯丙胺
    ("chaos_alchemist", "give_elixir_anodyne"),     # 18 混·安乐剂
    ("chaos_alchemist", "give_elixir_somatropin"),  # 19 混·生长激素
]

HEADER = [
    "# 由 tools/gen_soul_potions.py 从 表/里/混沌 药剂师的 give_* 生成 —— 不要手改，改完跑一次工具。",
    "# 池子共 %d 瓶：先 8 位随机数(0..255) 对 #cz20(=20) 取模得 0..19，再按编号 give。",
    "# 与源文件唯一区别：NBT 最前面多插 KitSoulPotion:1b（魂石到期按它 clear 掉）。",
]


def grab(subsys: str, fn: str) -> str:
    path = FUNCS / "skill" / subsys / (fn + ".mcfunction")
    for line in path.read_text(encoding="utf-8").splitlines():
        s = line.strip()
        if s.startswith("give "):
            return s
    raise SystemExit(f"[FAIL] {path} 里找不到 give 行")


def soulify(give_line: str) -> str:
    """插入 KitSoulPotion:1b，并剥掉原有的职业标记（KitAlchemist*/KitTainted*/KitChaos*），
    让魂石药水只是一瓶普通药水：不占药剂师本体的补货位、不被药剂师的 cast 逻辑消费。"""
    brace = give_line.index("{")
    head = give_line[: brace + 1] + "KitSoulPotion:1b,"
    body = give_line[brace + 1 :]
    body = re.sub(r"Kit(?:Alchemist|Tainted|Chaos)[A-Za-z]+:1b,", "", body)
    return head + body


def render() -> str:
    lines = [h.replace("%d", str(len(POOL))) for h in HEADER]
    lines.append("scoreboard players set @s kitpvp.soul_potion_rng 0")
    for i in range(8):
        lines.append(
            "execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_potion_rng %d" % (1 << i)
        )
    lines.append("scoreboard players operation @s kitpvp.soul_potion_rng %= #cz20 kitpvp.game")
    lines.append("")
    for idx, (subsys, fn) in enumerate(POOL):
        lines.append("# %d  %s/%s" % (idx, subsys, fn))
        lines.append("execute if score @s kitpvp.soul_potion_rng matches %d run %s" % (idx, soulify(grab(subsys, fn))))
    return "\n".join(lines) + "\n"


def main(argv: list[str]) -> int:
    text = render()
    if "--check" in argv:
        cur = TARGET.read_text(encoding="utf-8") if TARGET.exists() else ""
        if cur != text:
            print(f"[FAIL] {TARGET.relative_to(ROOT).as_posix()} 与源 give_* 不一致，跑 tools/gen_soul_potions.py")
            return 1
        print(f"[OK] {TARGET.relative_to(ROOT).as_posix()} 与源文件一致（{len(POOL)} 瓶）")
        return 0
    TARGET.parent.mkdir(parents=True, exist_ok=True)
    with open(TARGET, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(text)
    print(f"写入 {TARGET.relative_to(ROOT).as_posix()}：{len(POOL)} 瓶")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
