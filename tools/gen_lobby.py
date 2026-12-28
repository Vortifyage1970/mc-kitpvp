#!/usr/bin/env python3
"""从 kit/*.mcfunction 生成职业选择大厅的展示架、压力板和 pad_enter 坐标表。

用法：
    python tools/gen_lobby.py

生成（直接写进 src/data/kitpvp/functions/lobby/）：
    build_pads.mcfunction    压力板 setblock
    build_stands.mcfunction  仅补空展台，保留已有架子
    build.mcfunction         补齐加载区内的展台、板、灯饰和物品框
    unbuild.mcfunction       撤销加载区内本工具新增的内容
    pad_enter.mcfunction     踩板弹职业卡的坐标表

坐标按 1.20.1 职业战争存档定位。新增职业需补 ROWS、ICON 和 POSE。
"""
from __future__ import annotations

import json
import os
import re
import csv
import math
from pathlib import Path
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KIT_DIR = os.path.join(ROOT, "src", "data", "kitpvp", "functions", "kit")
OUT_DIR = os.path.join(ROOT, "src", "data", "kitpvp", "functions", "lobby")

# ---------------------------------------------------------------- 装备解析

SLOT_TO_ARMOR = {"armor.feet": 0, "armor.legs": 1, "armor.chest": 2, "armor.head": 3}
GEAR = re.compile(r"item replace entity @s (armor\.[a-z]+|weapon\.(?:mainhand|offhand)|hotbar\.(\d+)) with ([^\s{]+(?:\{.*\})?)")
# 有些职业的"手上那把"是 give 出去的（弓 / 钓竿 / 金苹果 / 金斧），盔甲也有 give 头盔的：
# 按 id 后缀认一下，只取第一个空槽，避免把牛排、箭、刷怪蛋塞进架子手里。
GIVE = re.compile(r"^give @s ([^\s{]+(?:\{.*\})?)", re.M)
HELD_SUFFIX = ("_sword", "_axe", "_pickaxe", "_shovel", "_hoe", "bow", "crossbow", "trident",
               "fishing_rod", "shield", "golden_apple", "potion")
ARMOR_SUFFIX = ("helmet", "chestplate", "leggings", "boots", "_head", "_skull")


def split_item(token: str):
    """minecraft:iron_helmet{...} -> ("minecraft:iron_helmet", "{...}" / None)"""
    if "{" in token:
        i = token.index("{")
        return token[:i], token[i:]
    return token, None


def kit_gear(name: str) -> dict:
    """读出职业的头/胸/腿/脚、主手、副手（缺的槽位返回 None）。"""
    path = os.path.join(KIT_DIR, name + ".mcfunction")
    text = open(path, encoding="utf-8").read()
    armor = [None, None, None, None]  # feet, legs, chest, head
    hands = [None, None]
    hotbar = []
    for m in GEAR.finditer(text):
        slot, bar, token = m.group(1), m.group(2), m.group(3)
        item = split_item(token)
        if slot in SLOT_TO_ARMOR:
            armor[SLOT_TO_ARMOR[slot]] = item
        elif slot == "weapon.mainhand":
            hands[0] = item
        elif slot == "weapon.offhand":
            hands[1] = item
        elif bar is not None:
            hotbar.append((int(bar), item))
    # 快捷栏里的东西按槽位顺序补进空着的手（0 号先算主手，其次副手）；
    # 只认"能拿在手上展示"的 id，别把牛排 / 南瓜派塞进架子手里
    def held(item):
        item_id = item[0].replace("minecraft:", "")
        return any(item_id.endswith(sfx) for sfx in HELD_SUFFIX)

    for _idx, item in sorted(hotbar):
        if not held(item):
            continue
        if hands[0] is None:
            hands[0] = item
        elif hands[1] is None:
            hands[1] = item
    for m in GIVE.finditer(text):
        item = split_item(m.group(1))
        item_id = item[0].replace("minecraft:", "")
        if any(item_id.endswith(sfx) for sfx in ARMOR_SUFFIX):
            order = [3, 2, 1, 0] if item_id.endswith(("helmet", "_head", "_skull")) else \
                    [2] if item_id.endswith("chestplate") else \
                    [1] if item_id.endswith("leggings") else [0]
            for slot in order:
                if armor[slot] is None:
                    armor[slot] = item
                    break
        elif any(item_id.endswith(sfx) for sfx in HELD_SUFFIX):
            if hands[0] is None:
                hands[0] = item
            elif hands[1] is None:
                hands[1] = item
    if name == "tainted_bomber":
        hands = [("minecraft:tnt", None), ("minecraft:flint_and_steel", None)]
    if name == "chaos":
        hands = [("minecraft:netherite_sword", None), ("minecraft:shield", None)]
    if name == "fighter":
        armor[2] = ("minecraft:iron_chestplate", None)
        armor[0] = ("minecraft:leather_boots", None)
        hands = [None, None]
    if name == "puppeteer":
        hands[1] = ("minecraft:shears", None)
    return {"armor": armor, "hands": hands}


def item_nbt(item) -> str:
    if not item:
        return "{}"
    item_id, tag = item
    if tag:
        return '{id:"%s",Count:1b,tag:%s}' % (item_id, tag)
    return '{id:"%s",Count:1b}' % item_id


# ---------------------------------------------------------------- 布点表
# kit 名 → (压力板 x, 压力板 y, 压力板 z, 架子 x, 架子 y, 架子 z, 朝向, DisabledSlots)
# 架子位于板后方相邻方块的中心，朝向过道。

# 左右以从入口向走廊深处看的方向为准。1.12.2 每排 11 格，新里翼只有 8 格。
LEFT = "warrior archer tank assassin arsonist ghost tamer enderman pirate".split()
RIGHT = "enchanter alchemist fisher bomber zombie farmer werewolf slime".split()


def wing(side, tainted):
    keys = (LEFT, RIGHT)[side]
    slots = [(i, k) for i,k in enumerate(keys)
             if not tainted or "tainted_"+k in TAINTED]
    if tainted:
        pads = [(227+4*i,68,(93,101)[side]) for i,_ in slots]
    else:
        pads = [(-226-4*i,71,(98,90)[side]) for i,_ in slots]
    assert all(i<8 for i,_ in slots) or not tainted
    return dict(name=("经典","里")[tainted]+("左","右")[side], pads=pads,
                rot=180 if side==tainted else 0,
                kits=[("tainted_" if tainted else "")+k for _,k in slots])


with open(Path(ROOT)/"tools/kits.csv",encoding="utf8") as registry_file:
    TAINTED = {row["key"] for row in csv.DictReader(registry_file) if row["category"]=="tainted"}
ROWS = [wing(side,t) for t in (False,True) for side in (0,1)]

# ---------------------------------------------------------------- 姿势表
# 每个职业一套 Pose（度）。已有 11 个照抄存档里的原值，其余按职业气质新写。
# 数值可以随便改：改完重跑脚本即可。

POSE = {
    # ---- 表·经典 A 排（原样保留） ----
    "warrior":        dict(Head=(0, 0, 0),   Body=(0, 0, 0),    RightArm=(-120, 0, 0),   LeftArm=(10, 0, 0),    RightLeg=(0, 0, 0),   LeftLeg=(0, 0, 0)),
    "archer":         dict(Head=(0, 0, 0),   Body=(0, 0, 0),    RightArm=(-90, 0, -40),  LeftArm=(-90, 0, 0),   RightLeg=(0, 0, 0),   LeftLeg=(0, 0, 0)),
    "tank":           dict(Head=(5, 0, 0),   Body=(0, 0, 0),    RightArm=(-40, 0, -15),  LeftArm=(90, 100, 25), RightLeg=(0, 0, 0),   LeftLeg=(0, 0, 0)),
    "assassin":       dict(Head=(20, 0, 0),  Body=(30, 0, 0),   RightArm=(-80, 0, -15),  LeftArm=(40, 0, 20),   RightLeg=(-40, 0, 0), LeftLeg=(40, 0, 0)),
    "arsonist":       dict(Head=(20, 0, 25), Body=(10, 0, -15), RightArm=(-150, 0, 20),  LeftArm=(-100, 0, -70), RightLeg=(15, 0, 0), LeftLeg=(-15, 0, 0)),
    "pirate":         dict(Head=(0, 0, 0),   Body=(0, 0, 0),    RightArm=(-90, -30, 0),  LeftArm=(-75, 0, 15),  RightLeg=(15, 0, 0),  LeftLeg=(-15, 0, 0)),
    "enderman":       dict(Head=(0, 0, 0),   Body=(0, 0, 0),    RightArm=(20, 0, 10),    LeftArm=(-110, 0, -10), RightLeg=(-30, 0, 0), LeftLeg=(30, 0, 0)),
    "slime":          dict(Head=(-10, 0, 0), Body=(15, 0, 0),   RightArm=(90, 0, -30),   LeftArm=(-120, 0, 30), RightLeg=(-60, 0, 0), LeftLeg=(30, 0, 0)),
    # ---- 表·幽灵（空手前倾，像在飘） ----
    "ghost":          dict(Head=(-10, 0, 0), Body=(-5, 0, 0),   RightArm=(-30, 0, -20),  LeftArm=(-30, 0, 20),  RightLeg=(8, 0, 0),   LeftLeg=(-8, 0, 0)),
    # ---- 表·经典 B 排（新写） ----
    "alchemist":      dict(Head=(10, 0, 0),  Body=(0, 0, 0),    RightArm=(-120, 0, -20), LeftArm=(-70, 0, 20),  RightLeg=(5, 0, 0),   LeftLeg=(-5, 0, 0)),
    "tamer":          dict(Head=(10, 0, 0),  Body=(25, 0, 0),   RightArm=(-95, 0, -10),  LeftArm=(-40, 0, 30),  RightLeg=(-45, 0, 0), LeftLeg=(45, 0, 0)),
    "fisher":         dict(Head=(10, 0, 0),  Body=(10, 0, 0),   RightArm=(-70, 0, -20),  LeftArm=(-90, 0, 30),  RightLeg=(10, 0, 0),  LeftLeg=(-10, 0, 0)),
    "zombie":         dict(Head=(0, 0, 0),   Body=(0, 0, 0),    RightArm=(-90, 0, 0),    LeftArm=(-90, 0, 0),   RightLeg=(0, 0, 0),   LeftLeg=(0, 0, 0)),
    "bomber":         dict(Head=(15, 0, 0),  Body=(5, 0, 0),    RightArm=(-110, 0, 10),  LeftArm=(-20, 0, -10), RightLeg=(8, 0, 0),   LeftLeg=(-8, 0, 0)),
    "werewolf":       dict(Head=(-20, 0, 0), Body=(40, 0, 0),   RightArm=(-40, 0, -45),  LeftArm=(-40, 0, 45),  RightLeg=(-15, 0, 0), LeftLeg=(15, 0, 0)),
    # ---- 里翼（前 3 个照抄存档，其余按"更极端"新写） ----
    "tainted_warrior": dict(Head=(10, 0, 15), Body=(20, 0, -10), RightArm=(-150, 0, -15), LeftArm=(-40, 0, 50), RightLeg=(-25, 0, 0), LeftLeg=(25, 0, 0)),
    "tainted_archer":  dict(Head=(5, 15, 0), Body=(10, 0, -8),  RightArm=(-130, -25, 15), LeftArm=(-75, 0, -45), RightLeg=(-25, 0, 0), LeftLeg=(20, 0, 0)),
    "tainted_tank":    dict(Head=(-15, 0, 0), Body=(-15, 0, 0), RightArm=(-30, 0, 60),   LeftArm=(-30, 0, -60), RightLeg=(-10, 0, 15), LeftLeg=(10, 0, -15)),
    # 里·纵火狂：木剑刚挥出去，人已经扭头在跑
    "tainted_arsonist": dict(Head=(0, 170, 0), Body=(-10, 0, 25), RightArm=(-125, 0, -35), LeftArm=(-60, 0, 40), RightLeg=(30, 0, 0), LeftLeg=(-40, 0, 0)),
    # 里·幽灵：双臂张开、头歪着飘
    "tainted_ghost":   dict(Head=(10, 0, 30), Body=(10, 0, 0),  RightArm=(-150, 0, -30), LeftArm=(-60, 0, 40), RightLeg=(10, 0, 0),  LeftLeg=(-10, 0, 0)),
    # 里·史莱姆：深蹲蓄力，准备火箭跳
    "tainted_slime":   dict(Head=(-25, 0, 0), Body=(10, 0, 0),  RightArm=(35, 0, -15),   LeftArm=(35, 0, 15),  RightLeg=(-20, 0, 10), LeftLeg=(-20, 0, -10)),
    # 里·驯兽师：指着前方，指挥仆从大军
    "tainted_tamer":   dict(Head=(-5, 0, 0),  Body=(5, 0, 0),   RightArm=(-88, 0, 0),    LeftArm=(10, 0, 20),  RightLeg=(10, 0, 0),  LeftLeg=(-10, 0, 0)),
    # 里·渔夫：三叉戟高举要砸下来
    "tainted_fisher":  dict(Head=(-10, 0, 0), Body=(15, 0, 0),  RightArm=(-160, 0, 10),  LeftArm=(-120, 0, -40), RightLeg=(15, 0, 0), LeftLeg=(-15, 0, 0)),
    # 里·末影人：举着传送枪平瞄，另一只手向后
    "tainted_enderman": dict(Head=(0, 0, 0),  Body=(5, 0, -8),  RightArm=(-86, 0, -6),  LeftArm=(15, 0, -30),  RightLeg=(12, 0, 0),  LeftLeg=(-12, 0, 0)),
    # 里·炸弹兵：彻底疯掉——双臂上扬外翻、头歪、后仰、两腿岔开
    "tainted_bomber":  dict(Head=(-20, 0, 40), Body=(-20, 0, 0), RightArm=(-160, 0, -60), LeftArm=(-160, 0, 60), RightLeg=(10, 0, 20), LeftLeg=(10, 0, -20)),
}

DEFAULT_POSE = dict(Head=(0, 0, 0), Body=(0, 0, 0), RightArm=(-90, 0, 0),
                    LeftArm=(-90, 0, 0), RightLeg=(0, 0, 0), LeftLeg=(0, 0, 0))
PARTS = ("Head", "Body", "RightArm", "LeftArm", "RightLeg", "LeftLeg")


def pose_nbt(kit: str) -> str:
    pose = POSE.get(kit, DEFAULT_POSE)
    body = ",".join("%s:[%sf,%sf,%sf]" % (p, float(pose.get(p, (0, 0, 0))[0]),
                                          float(pose.get(p, (0, 0, 0))[1]),
                                          float(pose.get(p, (0, 0, 0))[2])) for p in PARTS)
    return "{" + body + "}"


# ---------------------------------------------------------------- 生成


# 中央两排留出入口和起跳柱的中轴。星象面向内圈，背后是原存档的行星。
ROWS.extend([
    dict(name="北廊", pads=[(x,63,87) for x in (-12,-9,-6,-3,4,8,12)],
         rot=0, kits="chaos chaos_archer chaos_arsonist chaos_alchemist li_general zhuzhiwu zhanshishi".split()),
    dict(name="南廊", pads=[(x,63,109) for x in (-12,-8,-4,3,6,9,12)],
         rot=180, kits="fighter charger puppeteer civil li_zhujunze burger otto".split()),
])
STARS = {
    # x, z, 朝向, 镶边
    "sun": (-20,99,-90,"orange"),
    "mercury": (-18,88,-90,"light_gray"),
    "venus": (-10,80,0,"yellow"),
    "earth": (1,118,180,"blue"),
    "mars": (13,114,180,"red"),
    "halley": (4,78,0,"light_blue"),
    "uranus": (17,86,90,"light_blue"),
    "neptune": (20,98,90,"cyan"),
    "pluto": (-13,114,180,"purple"),
}

ICON = dict(zip(LEFT+RIGHT, (
    "iron_sword bow diamond_chestplate diamond_sword flint_and_steel golden_axe bone ender_pearl diamond_axe "
    "enchanting_table splash_potion fishing_rod tnt rotten_flesh wheat stone_axe slime_ball").split()))
ICON.update({k:ICON[k[8:]] for k in TAINTED})
ICON.update(tainted_bomber="tnt_minecart", tainted_farmer="golden_carrot",
            tainted_fisher="pufferfish", tainted_tamer="lead", tainted_alchemist="brewing_stand",
            tainted_enchanter="enchanted_book", tainted_arsonist="fire_charge", tainted_ghost="phantom_membrane")
for row, icons in zip(ROWS[4:], [
    "netherite_sword crossbow soul_campfire dragon_breath golden_helmet oak_boat tripwire_hook",
    "rabbit_hide golden_axe shears emerald name_tag cooked_chicken blaze_rod",
]):
    assert len(icons.split()) == len(row["kits"])
    ICON.update(zip(row["kits"], icons.split()))
ICON.update(sun="sunflower", mercury="iron_nugget", venus="gold_ingot", earth="grass_block",
            mars="red_sand", halley="ice", pluto="echo_shard", uranus="snowball", neptune="crossbow")

# 头、躯干、右臂、左臂、右腿、左腿。斗士收拳护脸，傀儡师提线，电棍压低重心。
def pose(head, body, right, left, stride=0):
    return dict(Head=head, Body=body, RightArm=right, LeftArm=left,
                RightLeg=(stride,0,5), LeftLeg=(-stride,0,-5))


POSE.update({
    "farmer": pose((18,-15,0),(14,8,0),(-64,10,18),(-30,0,-12),12),
    "enchanter": pose((25,0,0),(5,0,0),(-75,0,30),(-75,0,-30)),
    "tainted_farmer": pose((-8,15,12),(-8,20,3),(-150,0,22),(-40,5,-50),22),
    "tainted_alchemist": pose((5,-20,-10),(7,10,0),(-115,10,10),(-45,0,-38),8),
    "tainted_enchanter": pose((-25,5,10),(-15,0,5),(-150,0,35),(-95,0,-70)),
    "chaos": pose((0,20,8),(12,-18,0),(-130,5,32),(-70,12,-20),28),
    "chaos_archer": pose((5,-25,0),(0,25,0),(-92,0,-18),(-88,0,-52),15),
    "chaos_arsonist": pose((-18,0,-10),(-8,0,0),(-155,0,35),(-115,0,-60),13),
    "chaos_alchemist": pose((15,15,5),(10,-15,0),(-80,10,35),(-140,5,-20)),
    "li_general": pose((-6,20,0),(0,-15,0),(-140,0,15),(-25,0,-15),18),
    "zhuzhiwu": pose((6,-15,2),(10,10,0),(-58,0,28),(-82,0,-42),6),
    "zhanshishi": pose((28,15,0),(23,-10,0),(-45,0,15),(-60,0,-24),22),
    "fighter": pose((7,16,0),(11,-22,0),(-123,0,24),(-104,0,-16),28),
    "charger": pose((0,15,0),(28,-12,0),(-110,0,18),(48,0,-20),38),
    "puppeteer": pose((18,0,9),(6,0,0),(-106,0,32),(-121,0,-35),6),
    "civil": pose((0,10,8),(0,0,0),(-24,0,9),(-14,0,-12)),
    "li_zhujunze": pose((-20,-18,20),(-14,22,-10),(-160,0,55),(-45,0,-40),18),
    "burger": pose((22,0,0),(8,0,0),(-112,0,26),(-105,0,-27),8),
    "otto": pose((12,0,0),(32,0,0),(-85,0,10),(58,0,-12),43),
    "sun": pose((-26,0,0),(-8,0,0),(-145,0,52),(-145,0,-52)),
    "mercury": pose((5,20,0),(20,-18,0),(55,0,25),(-80,0,-22),36),
    "venus": pose((15,22,6),(5,-18,0),(-32,0,8),(-65,0,-30),8),
    "earth": pose((12,0,0),(0,0,0),(-75,0,18),(-75,0,-18)),
    "mars": pose((-6,-20,0),(10,20,0),(-155,0,15),(-80,0,-25),30),
    "halley": pose((-12,25,8),(18,-20,10),(48,0,40),(-155,0,-28),35),
    "uranus": pose((10,-12,0),(0,8,0),(-106,0,18),(-50,0,-20),12),
    "neptune": pose((-18,12,0),(0,-10,0),(-122,0,12),(-90,0,-38),18),
    "pluto": pose((20,-10,-8),(4,10,0),(-85,0,55),(-20,0,-22)),
})


def sites():
    for row in ROWS:
        assert len(row["pads"]) == len(row["kits"])
        for kit, pad in zip(row["kits"], row["pads"]):
            yield kit, pad, row["rot"]
    for kit, (x,z,yaw,_) in STARS.items():
        yield kit, (x,200,z), yaw


def main():
    out = Path(OUT_DIR)
    header = "# 由 tools/gen_lobby.py 生成。仅在区块已加载时手动布展。\n"
    def write(key, lines):
        (out/(key+".mcfunction")).write_bytes((header+"\n".join(lines)+"\n").encode())

    pads, stands, frames, decor, enters = [], [], [], [], ["tag @s add kitpvp.on_pad"]
    used = set()
    restore = []
    def replace_existing(lines, at, selector, slot, updates):
        # 只对旧展台做原位换装。每个展位首次保存一份快照，重复布展不能覆盖备份。
        target = f"{at} as @e[{selector},limit=1,sort=nearest]"
        saved = f"storage kitpvp:hall {slot}"
        lines.append(f"{target} unless data {saved} run data modify {saved} set from entity @s")
        for field,value in updates.items():
            lines.append(f"{target} if data {saved} run data modify entity @s {field} set value {value}")
            restore.append(f"{target} if data {saved} if data {saved}.{field} run data modify entity @s {field} set from {saved}.{field}")
            restore.append(f"{target} if data {saved} unless data {saved}.{field} run data remove entity @s {field}")
        restore.append(f"{target} if data {saved} run data remove {saved}")

    def block(lines,x,y,z,material):
        # 仅记录本次成功放入空气的方块，撤展时不会清掉原有金板或建筑。
        assert (x,y,z) not in used, (x,y,z)
        used.add((x,y,z))
        lines.append(f"execute if loaded {x} {y} {z} if block {x} {y} {z} minecraft:air store success score #placed kitpvp.game run setblock {x} {y} {z} minecraft:{material} keep")
        lines.append(f'execute if loaded {x} {y} {z} if score #placed kitpvp.game matches 1 if block {x} {y} {z} minecraft:{material} run summon minecraft:marker {x+.5} {y} {z+.5} {{Tags:["kitpvp.hall_block"],data:{{placed:"{material}"}}}}')
        lines.append("scoreboard players set #placed kitpvp.game 0")

    # 旧生成器把里纵火狂放在第 4 格，第二排两架压在板上。仅隐藏带旧标签的架子。
    for x,z in [(239,92),(227,101),(231,101)]:
        replace_existing(stands, f"execute if loaded {x} 68 {z} positioned {x+.5} 68 {z+.5}",
                         "type=armor_stand,tag=kitpvp.kit_stand,distance=..0.35",f"old_{x}_{z}",
                         dict(Invisible="1b", Marker="1b", ArmorItems="[{},{},{},{}]", HandItems="[{},{}]"))

    positions = list(sites())
    with open(Path(ROOT)/"tools/kits.csv",encoding="utf8") as f:
        registry = {row["key"] for row in csv.DictReader(f)}
    assert len(positions)==len(registry) and registry=={k for k,_,_ in positions}==set(ICON)
    assert registry <= POSE.keys(), registry-POSE.keys()
    for kit,(x,y,z),yaw in positions:
        dx,dz,facing = {0:(0,-1,3),180:(0,1,2),-90:(-1,0,5),90:(1,0,4)}[yaw]
        a,b = x+dx,z+dz
        gear = kit_gear(kit)
        def items(which):
            return ",".join(item_nbt(i) for i in gear[which])
        title=json.loads((Path(KIT_DIR)/"info"/(kit+".mcfunction")).read_text(encoding="utf8").splitlines()[1].split("tellraw @s ")[1])[1]["text"]
        block(pads,x,y,z,"light_weighted_pressure_plate")
        enters.append(f"execute if entity @s[x={x},y={y},z={z},dx=0,dy=0,dz=0] run function kitpvp:kit/info/{kit}")
        if y in (68,71):
            spot=f"execute if loaded {a} {y} {b} positioned {a+.5} {y} {b+.5}"
            replace_existing(stands,spot,"type=armor_stand,tag=kitpvp.kit_stand,distance=..0.35",
                             f"stand_{x}_{z}",dict(ArmorItems="["+items("armor")+"]",
                             HandItems="["+items("hands")+"]",Pose=pose_nbt(kit),DisabledSlots="4144959"))
        stands.append(f'execute if loaded {a} {y} {b} positioned {a+.5} {y} {b+.5} unless entity @e[type=armor_stand,distance=..0.35] run summon minecraft:armor_stand ~ ~ ~ {{Tags:["kitpvp.hall_stand"],NoGravity:1b,NoBasePlate:1b,ShowArms:1b,Invulnerable:1b,DisabledSlots:4144959,Rotation:[{yaw}f,0f],ArmorItems:[{items("armor")}],HandItems:[{items("hands")}],Pose:{pose_nbt(kit)}}}')
        if y in (63,200):
            block(decor,a,y+2,b,"sea_lantern")
        if y==200:
            color=STARS[kit][3]
            for side in (-1,1):
                block(decor,a+dz*side,y,b+dx*side,color+"_stained_glass")
                block(decor,a+dz*side,y+1,b+dx*side,"end_rod")
        icon = '{id:"minecraft:'+ICON[kit]+'",Count:1b,tag:{display:{Name:\''+json.dumps({"text":title,"italic":False},ensure_ascii=False)+'\'}}}'
        at=f"execute if loaded {x} {y+2} {z} positioned {x+.5} {y+2.5} {z+.5}"
        frames.append(f'{at} unless entity @e[type=item_frame,distance=..0.6] unless entity @e[type=glow_item_frame,distance=..0.6] run summon minecraft:glow_item_frame ~ ~ ~ {{Tags:["kitpvp.hall_frame"],Pos:[{x+.5}d,{y+2.5}d,{z+.5}d],Fixed:1b,Invulnerable:1b,Facing:{facing}b,TileX:{x},TileY:{y+2},TileZ:{z},ItemDropChance:0f,Item:{icon}}}')
        if y in (68,71):
            for frame in ("item_frame","glow_item_frame"):
                replace_existing(frames,at,f"type={frame},tag=!kitpvp.hall_frame,distance=..0.6",
                                 f"{frame}_{x}_{z}",dict(Item=icon,Fixed="1b"))
    for i in range(32):
        t=math.tau*i/32
        x,z=round(11*math.cos(t)),98+round(11*math.sin(t))
        block(decor,x,206,z,"sea_lantern" if i%4==0 else "light_blue_stained_glass")
    for key,lines in [("pads",pads),("stands",stands),("frames",frames),("decor",decor)]:
        write("build_"+key,lines)
    write("pad_enter",enters)
    write("build",["scoreboard players set #placed kitpvp.game 0"]+
          ["function kitpvp:lobby/build_"+key for key in ("decor","pads","stands","frames")]+
          ['tellraw @s {"text":"已补齐加载区内的职业展位。两翼与中央大厅需分别到场布展。","color":"aqua"}'])
    materials=sorted({line.split('placed:"')[1].split('"')[0] for line in pads+decor if 'placed:"' in line})
    undo=restore+["kill @e[type=armor_stand,tag=kitpvp.hall_stand]",
                  "kill @e[type=glow_item_frame,tag=kitpvp.hall_frame]"]
    for m in materials:
        undo.append('execute as @e[type=marker,tag=kitpvp.hall_block,nbt={data:{placed:"'+m+'"}}] at @s if block ~ ~ ~ minecraft:'+m+' run setblock ~ ~ ~ minecraft:air')
    write("unbuild",undo+["kill @e[type=marker,tag=kitpvp.hall_block]"])
    # 菜单复用原有文案和点击事件，只重排职业行。随机入口和返回键不动。
    for suffix, rows in [("", ROWS[:2]), ("_tainted", ROWS[2:4])]:
        menu = Path(KIT_DIR)/"list"/("classic"+suffix+".mcfunction")
        lines = menu.read_text(encoding="utf8").splitlines()
        cards = {}
        for i,line in enumerate(lines):
            match = re.search(r"kitpvp:kit/info/([a-z_]+)", line)
            if match:
                cards[match[1]] = i
        order = [k for row in rows for k in row["kits"]]
        assert set(cards)==set(order), menu
        ordered = [lines[cards[k]] for k in order]
        for i,line in zip(sorted(cards.values()),ordered):
            lines[i]=line
        menu.write_bytes(("\n".join(lines)+"\n").encode())
    print(f"{len(positions)} 个展位，{len(used)} 个布点")
    return 0


if __name__ == "__main__":
    sys.exit(main())
