#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""生成「试炼场景」：结构模板 .nbt + 放置/传送/菜单函数（全部由本脚本产出，别手改）。

用法：
    python tools/gen_trial.py            # 重写 src 里的模板与 trial/*.mcfunction
    python tools/gen_trial.py --check     # 只校验能否重建出一致结果

场景统一 40×20×40，按 SCENES 表的顺序编号（#trial 1..N），坐标也写在表里。
加一个场景 = 写一个 builder + 在 SCENES 里加一行 + 重跑本脚本。
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import nbt_tool as nt  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
STRUCT = ROOT / "src/data/kitpvp/structures"
FUNCS = ROOT / "src/data/kitpvp/functions"

SX, SY, SZ = 40, 20, 40
BASE_Y = 64
DATAVERSION = 3465


def K(name, **props):
    return (name, tuple(sorted(props.items())))


# ---- 方块字典 -------------------------------------------------------------
AIR = K("minecraft:air")
STONE = K("minecraft:stone")
ANDESITE = K("minecraft:andesite")
COBBLE = K("minecraft:cobblestone")
STONE_BRICKS = K("minecraft:stone_bricks")
SMOOTH = K("minecraft:smooth_stone")
GRAVEL = K("minecraft:gravel")
DIRT = K("minecraft:dirt")
COARSE = K("minecraft:coarse_dirt")
GRASS = K("minecraft:grass_block")
SAND = K("minecraft:sand")
SANDSTONE = K("minecraft:sandstone")
WATER = K("minecraft:water")
FARMLAND = K("minecraft:farmland", moisture="7")
OAK_LOG = K("minecraft:oak_log", axis="y")
OAK_PLANKS = K("minecraft:oak_planks")
OAK_LEAVES = K("minecraft:oak_leaves", persistent="true")
SPRUCE_LOG = K("minecraft:spruce_log", axis="y")
SPRUCE_LEAVES = K("minecraft:spruce_leaves", persistent="true")
OAK_FENCE = K("minecraft:oak_fence")
OAK_GATE = K("minecraft:oak_fence_gate")
LANTERN = K("minecraft:lantern", hanging="false")
LANTERN_H = K("minecraft:lantern", hanging="true")
CHAIN = K("minecraft:chain", axis="y")
GLASS = K("minecraft:glass")
IRON_BARS = K("minecraft:iron_bars")
TARGET = K("minecraft:target")
HAY = K("minecraft:hay_block", axis="y")
COMPOSTER = K("minecraft:composter")
BARREL = K("minecraft:barrel", facing="up")
POPPY = K("minecraft:poppy")
DANDELION = K("minecraft:dandelion")
GLOWSTONE = K("minecraft:glowstone")
SNOW = K("minecraft:snow_block")
ICE = K("minecraft:ice")
PACKED_ICE = K("minecraft:packed_ice")
DEAD_BUSH = K("minecraft:dead_bush")
PRISMARINE = K("minecraft:prismarine_bricks")


def concrete(color):
    return K("minecraft:%s_concrete" % color)


class Grid:
    def __init__(self):
        self.cells = {}

    def set(self, x, y, z, block):
        if 0 <= x < SX and 0 <= y < SY and 0 <= z < SZ:
            if block is AIR:
                self.cells.pop((x, y, z), None)
            else:
                self.cells[(x, y, z)] = block

    def box(self, x0, y0, z0, x1, y1, z1, block):
        for x in range(min(x0, x1), max(x0, x1) + 1):
            for y in range(min(y0, y1), max(y0, y1) + 1):
                for z in range(min(z0, z1), max(z0, z1) + 1):
                    self.set(x, y, z, block)

    def disc(self, cx, cz, y, r, block, inner=0.0):
        rr, ii = r * r, inner * inner
        n = int(r) + 1
        for dx in range(-n, n + 1):
            for dz in range(-n, n + 1):
                if ii <= dx * dx + dz * dz <= rr:
                    self.set(int(cx) + dx, y, int(cz) + dz, block)

    def ring_wall(self, cx, cz, y0, y1, r, block):
        rr = r * r
        n = int(r) + 1
        for dx in range(-n, n + 1):
            for dz in range(-n, n + 1):
                if (r - 0.8) ** 2 <= dx * dx + dz * dz <= rr:
                    for y in range(y0, y1 + 1):
                        self.set(int(cx) + dx, y, int(cz) + dz, block)

    def to_nbt(self):
        palette, index, blocks = [], {}, []
        for pos in sorted(self.cells):
            block = self.cells[pos]
            if block not in index:
                index[block] = len(palette)
                palette.append(block)
            blocks.append({
                "pos": (9, nt._L(3, list(pos))),
                "state": (3, index[block]),
            })
        pal = []
        for name, props in palette:
            entry = {"Name": (8, name)}
            if props:
                entry["Properties"] = (10, {k: (8, v) for k, v in props})
            pal.append(entry)
        return {
            "DataVersion": (3, DATAVERSION),
            "size": (9, nt._L(3, [SX, SY, SZ])),
            "palette": (9, nt._L(10, pal)),
            "blocks": (9, nt._L(10, blocks)),
            "entities": (9, nt._L(10, [])),
        }


def h(x, z, salt=0):
    return abs((x * 73856093) ^ (z * 19349663) ^ (salt * 83492791)) % 100


def hz(x, z, salt=0):
    """连续一点的值 (-1..1)，用来做山体起伏。"""
    return (h(x, z, salt) / 50.0) - 1.0


# ---- 公共零件 -------------------------------------------------------------
def base_ground(g, surface=GRASS, patch=COARSE, patch_rate=16):
    g.box(0, 0, 0, SX - 1, 1, SZ - 1, STONE)
    for x in range(SX):
        for z in range(SZ):
            g.set(x, 2, z, surface if h(x, z, 3) >= patch_rate else patch)


def tree(g, x, z, spruce=False):
    trunk = SPRUCE_LOG if spruce else OAK_LOG
    leaf = SPRUCE_LEAVES if spruce else OAK_LEAVES
    height = 5 if spruce else 4
    g.box(x, 3, z, x, 2 + height, z, trunk)
    top = 2 + height
    g.disc(x, z, top, 2.6, leaf)
    g.disc(x, z, top - 1, 3.2, leaf, inner=2.2)
    g.disc(x, z, top + 1, 2.2, leaf)


def lantern_post(g, x, z, height=3):
    g.box(x, 3, z, x, 2 + height, z, OAK_FENCE)
    g.set(x, 3 + height, z, LANTERN)


def hedge(g, block=OAK_LEAVES):
    for i in range(SX):
        g.set(i, 3, 0, block)
        g.set(i, 3, SZ - 1, block)
        g.set(0, 3, i, block)
        g.set(SX - 1, 3, i, block)


def flowers(g, x0, z0, x1, z1, rate=7):
    for x in range(x0, x1):
        for z in range(z0, z1):
            if h(x, z, 11) < rate:
                g.set(x, 3, z, POPPY if h(x, z, 12) < 50 else DANDELION)


# ---- 1 · 靶场 -------------------------------------------------------------
def build_range():
    g = Grid()
    base_ground(g)
    hedge(g)
    g.box(18, 2, 3, 21, 2, SZ - 5, GRAVEL)
    g.box(13, 3, 3, 26, 3, 8, SMOOTH)
    for x, z in ((13, 3), (26, 3), (13, 8), (26, 8)):
        g.box(x, 4, z, x, 5, z, OAK_FENCE)
        g.set(x, 6, z, LANTERN)
    g.box(14, 6, 3, 25, 6, 5, OAK_PLANKS)
    for dist, color in ((10, "white"), (15, "light_blue"), (20, "yellow"),
                        (25, "orange"), (30, "red")):
        z = 8 + dist
        g.box(12, 3, z, 27, 3, z, concrete(color))
        if dist % 10 == 0:
            g.box(19, 4, z, 20, 5, z, OAK_FENCE)
            g.box(19, 6, z, 20, 7, z, TARGET)
            g.set(18, 3, z, HAY)
            g.set(21, 3, z, HAY)
    for x, z, s in ((5, 6, False), (34, 8, True), (6, 33, True), (33, 32, False)):
        tree(g, x, z, s)
    flowers(g, 3, 10, 17, SZ - 4)
    flowers(g, 23, 10, SZ - 3, SZ - 4)
    lantern_post(g, 12, 20)
    lantern_post(g, 27, 30)
    return g


# ---- 2 · 小竞技场 ---------------------------------------------------------
def build_arena():
    g = Grid()
    base_ground(g, patch=DIRT, patch_rate=10)
    c = 19.5
    g.disc(c, c, 2, 15.5, SMOOTH)
    g.disc(c, c, 2, 11.5, SAND)
    g.disc(c, c, 2, 3.5, concrete("red"), inner=0)
    for dx, dz in ((-6, -6), (6, -6), (-6, 6), (6, 6)):
        g.set(int(c) + dx, 3, int(c) + dz, concrete("blue"))
    g.ring_wall(c, c, 3, 4, 16.5, STONE_BRICKS)
    g.ring_wall(c, c, 5, 5, 16.5, SMOOTH)
    for dx, dz in ((0, -17), (0, 17), (-17, 0), (17, 0)):
        x, z = int(c) + dx, int(c) + dz
        g.box(x, 3, z, x, 8, z, STONE_BRICKS)
        g.set(x, 9, z, LANTERN)
    for step, r in enumerate((18, 19, 20)):
        g.ring_wall(c, c, 3, 2 + step, r, (COBBLE, STONE, ANDESITE)[step % 3])
    for x, z in ((3, 3), (36, 3), (3, 36), (36, 36)):
        tree(g, x, z, spruce=(x + z) % 2 == 0)
    flowers(g, 2, 2, 8, 8)
    return g


# ---- 3 · 农场 -------------------------------------------------------------
def build_farm():
    g = Grid()
    base_ground(g)
    hedge(g, OAK_FENCE)
    for px, pz in ((6, 6), (22, 6), (6, 22), (22, 22)):
        for x in range(px, px + 10):
            for z in range(pz, pz + 10):
                edge = x in (px, px + 9) or z in (pz, pz + 9)
                g.set(x, 2, z, DIRT if edge else FARMLAND)
                if not edge:
                    g.set(x, 3, z, K("minecraft:wheat", age="7")
                          if h(x, z, 21) < 70 else K("minecraft:carrots", age="7"))
    for x in range(6, 32):
        g.set(x, 2, 19, WATER)
    for z in range(6, 32):
        g.set(19, 2, z, WATER)
    g.box(30, 3, 4, 37, 6, 11, OAK_PLANKS)
    g.box(30, 7, 4, 37, 7, 11, STONE_BRICKS)
    g.box(32, 3, 4, 33, 4, 4, AIR)
    g.set(31, 3, 5, HAY)
    g.set(36, 3, 10, BARREL)
    g.set(9, 3, 33, COMPOSTER)
    g.box(10, 3, 33, 11, 4, 33, HAY)
    g.set(30, 3, 30, COMPOSTER)
    for x, z, s in ((4, 15, False), (35, 20, False), (4, 34, True), (34, 34, True)):
        tree(g, x, z, s)
    lantern_post(g, 19, 14)
    lantern_post(g, 19, 34)
    lantern_post(g, 14, 19)
    return g


# ---- 4 · 收容所 -----------------------------------------------------------
def build_sanctuary():
    g = Grid()
    base_ground(g, patch_rate=30)
    x0, x1, z0, z1 = 8, 31, 8, 31
    for x in range(x0, x1 + 1):
        for z in range(z0, z1 + 1):
            if x in (x0, x1) or z in (z0, z1):
                g.box(x, 3, z, x, 6, z, STONE_BRICKS)
            g.set(x, 8, z, GLASS)
    for x in range(13, 27, 3):
        g.box(x, 4, z0, x, 5, z0, IRON_BARS)
        g.box(x, 4, z1, x, 5, z1, IRON_BARS)
    g.box(19, 3, z1, 20, 5, z1, AIR)
    g.set(19, 3, z1 - 1, OAK_GATE)
    for z in (15, 22):
        for x in range(x0 + 1, x1):
            if (x + z) % 7 != 0:
                g.box(x, 3, z, x, 5, z, IRON_BARS)
    g.box(19, 2, z0 + 1, 20, 2, z1 - 1, SMOOTH)
    for z in (11, 18, 26):
        g.set(11, 3, z, HAY)
        g.set(12, 3, z, HAY)
        g.set(28, 2, z, WATER)
    for x, z, s in ((3, 3, True), (36, 3, False), (3, 36, False), (36, 36, True)):
        tree(g, x, z, s)
    for x, z in ((x0, z0), (x1, z0), (x0, z1), (x1, z1)):
        g.set(x, 7, z, LANTERN)
    lantern_post(g, 19, 4)
    lantern_post(g, 19, 36)
    flowers(g, 2, 2, 7, 7)
    return g


# ---- 5 · 村庄 -------------------------------------------------------------
def house(g, x, z, w, d, roof=OAK_PLANKS):
    g.box(x, 3, z, x + w - 1, 5, z + d - 1, OAK_PLANKS)
    g.box(x + 1, 3, z + 1, x + w - 2, 5, z + d - 2, AIR)
    g.box(x + w // 2, 3, z, x + w // 2, 4, z, AIR)
    g.box(x - 1, 6, z - 1, x + w, 6, z + d, roof)
    g.box(x, 7, z, x + w - 1, 7, z + d - 1, roof)
    g.set(x + 1, 3, z + 1, HAY)


def build_village():
    g = Grid()
    base_ground(g)
    # 十字土路
    g.box(18, 2, 2, 21, 2, SZ - 3, DIRT)
    g.box(2, 2, 18, SZ - 3, 2, 21, DIRT)
    # 四栋屋子
    house(g, 5, 5, 8, 7)
    house(g, 27, 5, 8, 7)
    house(g, 5, 28, 8, 7)
    house(g, 27, 28, 8, 7)
    # 中央水井
    g.ring_wall(19.5, 19.5, 3, 3, 2.6, COBBLE)
    g.box(18, 3, 18, 21, 3, 21, WATER)
    g.box(17, 4, 17, 22, 4, 17, OAK_FENCE)
    g.box(17, 4, 22, 22, 4, 22, OAK_FENCE)
    g.set(17, 5, 17, LANTERN)
    g.set(22, 5, 22, LANTERN)
    # 小菜园 + 围栏
    for x in range(28, 35):
        for z in range(15, 20):
            g.set(x, 2, z, FARMLAND)
            g.set(x, 3, z, K("minecraft:wheat", age="7"))
    g.box(27, 3, 14, 35, 3, 14, OAK_FENCE)
    g.box(27, 3, 20, 35, 3, 20, OAK_FENCE)
    # 路灯
    for x, z in ((18, 8), (21, 8), (18, 30), (21, 30), (8, 18), (8, 21), (30, 18), (30, 21)):
        lantern_post(g, x, z, 2)
    for x, z, s in ((3, 14, False), (36, 14, True), (3, 24, True), (36, 24, False)):
        tree(g, x, z, s)
    return g


# ---- 6 · 地下洞穴 ---------------------------------------------------------
def build_cavern():
    g = Grid()
    # 整块实心，再掏出椭球洞穴
    g.box(0, 0, 0, SX - 1, SY - 1, SZ - 1, STONE)
    cx, cy, cz = 19.5, 9.0, 19.5
    rx, ry, rz = 17.0, 7.0, 17.0
    for x in range(SX):
        for y in range(3, SY - 1):
            for z in range(SZ):
                dx = (x + 0.5 - cx) / rx
                dy = (y + 0.5 - cy) / ry
                dz = (z + 0.5 - cz) / rz
                if dx * dx + dy * dy + dz * dz <= 1.0:
                    g.set(x, y, z, AIR)
    # 地面：碎石 + 石头混铺
    for x in range(SX):
        for z in range(SZ):
            if g.cells.get((x, 3, z)) is None and y_in_cavern(x, 3, z, cx, cy, cz, rx, ry, rz):
                g.set(x, 2, z, GRAVEL if h(x, z, 5) < 55 else STONE)
    # 钟乳石（从洞顶往下）
    for x in range(SX):
        for z in range(SZ):
            top = cavern_top(x, z, cx, cy, cz, rx, ry, rz)
            if top and h(x, z, 7) < 9:
                g.set(x, top, z, K("minecraft:pointed_dripstone", vertical_direction="down", thickness="tip"))
    # 石笋（往上）
    for x in range(SX):
        for z in range(SZ):
            if h(x, z, 9) < 7 and y_in_cavern(x, 4, z, cx, cy, cz, rx, ry, rz):
                g.set(x, 3, z, K("minecraft:pointed_dripstone", vertical_direction="up", thickness="tip"))
    # 荧石簇
    for x, z in ((10, 10), (29, 10), (10, 29), (29, 29), (19, 12), (19, 27)):
        g.set(x, 14, z, GLOWSTONE)
    # 中央小竞技圈
    g.disc(cx, cz, 3, 7.5, STONE_BRICKS)
    g.disc(cx, cz, 3, 5.5, GRAVEL)
    for dx, dz in ((0, -8), (0, 8), (-8, 0), (8, 0)):
        g.set(int(cx) + dx, 4, int(cz) + dz, LANTERN)
    return g


def y_in_cavern(x, y, z, cx, cy, cz, rx, ry, rz):
    dx = (x + 0.5 - cx) / rx
    dy = (y + 0.5 - cy) / ry
    dz = (z + 0.5 - cz) / rz
    return dx * dx + dy * dy + dz * dz <= 1.0


def cavern_top(x, z, cx, cy, cz, rx, ry, rz):
    for y in range(SY - 1, 3, -1):
        if y_in_cavern(x, y, z, cx, cy, cz, rx, ry, rz):
            return y
    return None


# ---- 7 · 试炼大厅 ---------------------------------------------------------
def build_hall():
    g = Grid()
    g.box(0, 0, 0, SX - 1, 1, SZ - 1, STONE_BRICKS)
    # 地面棋盘
    for x in range(SX):
        for z in range(SZ):
            g.set(x, 2, z, STONE_BRICKS if (x // 4 + z // 4) % 2 == 0 else SMOOTH)
    # 外墙 8 格高 + 玻璃窗
    for x in range(SX):
        for z in range(SZ):
            if x in (0, SX - 1) or z in (0, SZ - 1):
                g.box(x, 3, z, x, 10, z, STONE_BRICKS)
                if (x + z) % 5 == 0:
                    g.box(x, 6, z, x, 8, z, GLASS)
    # 天花板
    g.box(0, 16, 0, SX - 1, 16, SZ - 1, STONE_BRICKS)
    for x in range(8, 32, 8):
        for z in range(8, 32, 8):
            g.box(x, 16, z, x + 3, 16, z + 3, GLASS)
    # 八根柱子
    for x, z in ((6, 6), (33, 6), (6, 33), (33, 33), (6, 19), (33, 19), (19, 6), (19, 33)):
        g.box(x, 3, z, x, 15, z, STONE_BRICKS)
        g.set(x, 3, z, SMOOTH)
    # 吊灯
    for x, z in ((12, 12), (27, 12), (12, 27), (27, 27)):
        g.box(x, 13, z, x, 15, z, CHAIN)
        g.set(x, 12, z, LANTERN_H)
    # 两侧阶梯看台
    for step in range(3):
        y = 3 + step
        g.box(1, y, 10 - step, 1, y, 29 + step, STONE_BRICKS)
        g.box(SX - 2, y, 10 - step, SX - 2, y, 29 + step, STONE_BRICKS)
    # 中央试炼台
    g.box(15, 3, 15, 24, 3, 24, SMOOTH)
    g.box(16, 4, 16, 23, 4, 23, concrete("light_blue"))
    for x, z in ((14, 14), (25, 14), (14, 25), (25, 25)):
        g.box(x, 4, z, x, 5, z, OAK_FENCE)
        g.set(x, 6, z, LANTERN)
    return g


# ---- 8 · 四面环山 ---------------------------------------------------------
def build_valley():
    g = Grid()
    base_ground(g)
    # 山：离边缘越近越高
    for x in range(SX):
        for z in range(SZ):
            d = min(x, z, SX - 1 - x, SZ - 1 - z)
            if d < 9:
                height = int((9 - d) * 1.9 + hz(x, z, 31) * 1.5)
                height = max(0, min(height, 14))
                for y in range(3, 3 + height):
                    block = STONE if y < 5 + height // 2 else (DIRT if y < 6 + height // 2 else GRASS)
                    g.set(x, y, z, block)
    # 中央湖
    g.disc(19.5, 19.5, 2, 8.5, SAND)
    g.disc(19.5, 19.5, 2, 7.0, WATER)
    g.disc(19.5, 19.5, 3, 6.0, WATER)
    # 瀑布：从北侧山壁落到湖里
    for y in range(4, 13):
        g.set(19, y, 10, WATER)
    # 岸边树 + 石头
    for x, z in ((9, 9), (30, 9), (9, 30), (30, 30), (13, 26), (26, 13)):
        tree(g, x, z, spruce=h(x, z, 41) < 50)
    for x, z in ((12, 12), (27, 27), (12, 27), (27, 12)):
        g.set(x, 3, z, COBBLE)
    flowers(g, 10, 10, 30, 30)
    return g


# ---- 9 · 竞技场 I（方形沙场）---------------------------------------------
def build_arena1():
    g = Grid()
    base_ground(g, patch=DIRT, patch_rate=25)
    g.box(7, 2, 7, 32, 2, 32, SAND)
    g.box(6, 3, 6, 33, 4, 6, STONE_BRICKS)
    g.box(6, 3, 33, 33, 4, 33, STONE_BRICKS)
    g.box(6, 3, 6, 6, 4, 33, STONE_BRICKS)
    g.box(33, 3, 6, 33, 4, 33, STONE_BRICKS)
    g.box(19, 3, 6, 20, 4, 6, AIR)
    g.box(19, 3, 33, 20, 4, 33, AIR)
    for x, z in ((6, 6), (33, 6), (6, 33), (33, 33)):
        g.box(x, 5, z, x, 7, z, STONE_BRICKS)
        g.set(x, 8, z, LANTERN)
    for x, z, s in ((2, 2, True), (37, 2, False), (2, 37, False), (37, 37, True)):
        tree(g, x, z, s)
    return g


# ---- 10 · 竞技场 II（圆形阶梯）-------------------------------------------
def build_arena2():
    g = Grid()
    base_ground(g, patch=SAND, patch_rate=20)
    c = 19.5
    g.disc(c, c, 2, 13.5, SAND)
    g.disc(c, c, 2, 13.5, SAND)
    for i, r in enumerate((15.5, 16.8, 18.1)):
        g.ring_wall(c, c, 3, 2 + i, r, (STONE_BRICKS, SMOOTH, COBBLE)[i])
    g.ring_wall(c, c, 6, 6, 15.5, IRON_BARS)
    for dx, dz in ((0, -16), (0, 16), (-16, 0), (16, 0)):
        g.box(int(c) + dx, 3, int(c) + dz, int(c) + dx, 5, int(c) + dz, AIR)
    for i in range(8):
        import math
        a = math.pi * i / 4
        x = int(c + 17.2 * math.cos(a))
        z = int(c + 17.2 * math.sin(a))
        g.box(x, 3, z, x, 8, z, STONE_BRICKS)
        g.set(x, 9, z, LANTERN)
    return g


# ---- 11 · 竞技场 III（护城河 + 双层看台）----------------------------------
def build_arena3():
    g = Grid()
    base_ground(g, patch=DIRT, patch_rate=30)
    c = 19.5
    g.disc(c, c, 3, 7.0, SMOOTH)
    g.disc(c, c, 4, 4.5, concrete("yellow"))
    for r0, r1, y in ((7.0, 9.0, 2),):
        pass
    # 护城河
    for dx in range(-12, 13):
        for dz in range(-12, 13):
            d = dx * dx + dz * dz
            if 7.5 ** 2 <= d <= 10.5 ** 2:
                g.set(int(c) + dx, 2, int(c) + dz, WATER)
    # 双层看台
    for i, r in enumerate((11.5, 13.0, 14.5, 16.0)):
        g.ring_wall(c, c, 3, 3 + i // 2, r, (STONE_BRICKS, SMOOTH)[i % 2])
    # 立柱
    for i in range(8):
        import math
        a = math.pi * (i + 0.5) / 4
        x = int(c + 17.5 * math.cos(a))
        z = int(c + 17.5 * math.sin(a))
        g.box(x, 3, z, x, 9, z, STONE_BRICKS)
        g.set(x, 10, z, LANTERN)
    # 四座桥跨过护城河
    for dx, dz in ((0, 1), (0, -1), (1, 0), (-1, 0)):
        for t in range(6, 11):
            x = int(c + dx * t)
            z = int(c + dz * t)
            g.set(x, 3, z, SMOOTH)
    return g


# ---- 12 · 雪原冰湖 --------------------------------------------------------
def build_snow():
    g = Grid()
    g.box(0, 0, 0, SX - 1, 1, SZ - 1, STONE)
    for x in range(SX):
        for z in range(SZ):
            g.set(x, 2, z, SNOW if h(x, z, 3) >= 20 else K("minecraft:powder_snow"))
    g.disc(19.5, 19.5, 2, 9.0, PACKED_ICE)
    g.disc(19.5, 19.5, 2, 7.0, ICE)
    for x, z, s in ((5, 5, True), (34, 5, True), (5, 34, True), (34, 34, True), (12, 30, True)):
        tree(g, x, z, s)
    for x, z in ((14, 14), (25, 25), (14, 25), (25, 14)):
        g.box(x, 3, z, x, 4, z, SNOW)
    lantern_post(g, 19, 8)
    lantern_post(g, 19, 31)
    return g


# ---- 13 · 沙漠废墟 --------------------------------------------------------
def build_desert():
    g = Grid()
    for x in range(SX):
        for z in range(SZ):
            g.set(x, 2, z, SAND if h(x, z, 3) >= 25 else SANDSTONE)
    # 沙丘
    for x in range(SX):
        for z in range(SZ):
            dune = int(1.6 + hz(x, z, 51) * 1.2)
            for y in range(3, 3 + max(0, dune)):
                g.set(x, y, z, SAND)
    # 残柱
    for x, z in ((12, 12), (26, 12), (12, 26), (26, 26)):
        height = 4 + h(x, z, 61) % 4
        for y in range(3, 3 + height):
            g.set(x, y, z, SANDSTONE)
        g.set(x, 3 + height, z, SANDSTONE if h(x, z, 62) < 50 else AIR)
    # 中央祭台
    g.box(16, 3, 16, 23, 3, 23, SANDSTONE)
    g.box(17, 4, 17, 22, 4, 22, K("minecraft:chiseled_sandstone"))
    g.set(19, 5, 19, K("minecraft:sandstone_slab", type="bottom"))
    g.set(20, 5, 20, K("minecraft:sandstone_slab", type="bottom"))
    for x, z in ((8, 30), (31, 8), (31, 31), (8, 8)):
        g.set(x, 3, z, DEAD_BUSH)
    return g


# ---- 14 · 水下沉船 --------------------------------------------------------
def build_ocean():
    g = Grid()
    for x in range(SX):
        for z in range(SZ):
            g.set(x, 2, z, SAND if h(x, z, 3) >= 40 else GRAVEL)
    # 灌水
    for x in range(SX):
        for y in range(3, 12):
            for z in range(SZ):
                g.set(x, y, z, WATER)
    # 沉船（橡木船体）
    for x in range(12, 28):
        for y in range(3, 8):
            for z in range(14, 26):
                edge = x in (12, 27) or z in (14, 25) or y in (3, 7)
                if edge and not (12 < x < 27 and 14 < z < 25 and 3 < y < 7):
                    g.set(x, y, z, OAK_PLANKS)
    g.box(13, 4, 15, 26, 6, 24, AIR)
    g.box(13, 3, 15, 26, 3, 24, OAK_PLANKS)
    for y in range(8, 15):
        g.set(19, y, 19, OAK_FENCE)
    g.set(19, 15, 19, LANTERN_H)
    for x, z in ((6, 6), (33, 6), (6, 33), (33, 33)):
        g.set(x, 3, z, PRISMARINE)
    return g


# ---- 场景表 ---------------------------------------------------------------
SCENES = [
    dict(key="range", name="靶场", desc="10/15/20/25/30 格标线与靶子，测弓箭与远程技能",
         x=600, z=0, spawn=(19.5, 4, 6.5), yaw=0, build=build_range),
    dict(key="arena", name="小竞技场", desc="圆形石砖场，测近战与位移技能",
         x=680, z=0, spawn=(19.5, 3, 19.5), yaw=0, build=build_arena),
    dict(key="farm", name="农场", desc="耕地 / 水渠 / 谷仓，测农夫与里农夫",
         x=600, z=80, spawn=(19.5, 3, 19.5), yaw=0, build=build_farm),
    dict(key="sanctuary", name="收容所", desc="封闭石砖房 + 铁栏隔间 + 玻璃顶，关住召唤物",
         x=680, z=80, spawn=(19.5, 3, 30.5), yaw=180, build=build_sanctuary),
    dict(key="village", name="村庄", desc="土路、四栋民宅、水井、菜园，测搜刮与巷战",
         x=600, z=160, spawn=(19.5, 3, 14.5), yaw=0, build=build_village),
    dict(key="cavern", name="地下洞穴", desc="封闭洞窟 + 钟乳石 + 中央竞技圈，测近身与视野",
         x=680, z=160, spawn=(19.5, 4, 19.5), yaw=0, build=build_cavern),
    dict(key="hall", name="试炼大厅", desc="室内大厅：柱廊、吊灯、阶梯看台、中央试炼台",
         x=600, z=240, spawn=(19.5, 5, 20.0), yaw=0, build=build_hall),
    dict(key="valley", name="四面环山", desc="山坳、瀑布、湖心，测高地与远射",
         x=680, z=240, spawn=(19.5, 3, 24.5), yaw=0, build=build_valley),
    dict(key="arena1", name="竞技场 I", desc="方形沙场雏形：低墙 + 四柱 + 两个门洞",
         x=600, z=320, spawn=(19.5, 3, 19.5), yaw=0, build=build_arena1),
    dict(key="arena2", name="竞技场 II", desc="圆形阶梯雏形：三级看台 + 铁栏顶圈",
         x=680, z=320, spawn=(19.5, 3, 19.5), yaw=0, build=build_arena2),
    dict(key="arena3", name="竞技场 III", desc="护城河 + 双层看台 + 八柱，雏形最完整",
         x=600, z=400, spawn=(19.5, 4, 19.5), yaw=0, build=build_arena3),
    dict(key="snow", name="雪原冰湖", desc="雪原、冰湖、雪松，测冰面走位",
         x=680, z=400, spawn=(19.5, 3, 12.5), yaw=0, build=build_snow),
    dict(key="desert", name="沙漠废墟", desc="沙丘、残柱、祭台，测开阔地远程对枪",
         x=600, z=480, spawn=(19.5, 3, 19.5), yaw=0, build=build_desert),
    dict(key="ocean", name="水下沉船", desc="整片水域 + 沉船甲板，测水中与船内近战",
         x=680, z=480, spawn=(19.5, 8, 19.5), yaw=0, build=build_ocean),
]


# ---- 生成 mcfunction ------------------------------------------------------
def gen_functions(check=False) -> bool:
    ok = True

    def w(path: Path, lines: list[str]) -> None:
        nonlocal ok
        body = "\n".join(lines) + "\n"
        if path.is_file() and path.read_text(encoding="utf-8") == body:
            return
        if check:
            print("[FAIL] " + path.name)
            ok = False
            return
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(body.encode("utf-8"))

    place = [
        "# 由 tools/gen_trial.py 生成 —— 不要手改，改完跑一次工具。",
        "# 按 #trial 清空体积并重放模板（统一 %d×%d×%d，放之前先 forceload）" % (SX, SY, SZ),
        "# ⚠ 不 forceload 会撞上「未加载区块 ⇒ fill / place template 静默空放」",
    ]
    spawn = ["# 由 tools/gen_trial.py 生成 —— 不要手改。按玩家自己的 kitpvp.trial 落到对应出生点。"]
    leave = ["# 由 tools/gen_trial.py 生成 —— 不要手改。离开时释放该场地的 forceload。"]
    menu = [
        "# 由 tools/gen_trial.py 生成 —— 不要手改。试炼场景菜单（debug 入口调用）。",
        'tellraw @s [{"text":"═══════ 试炼场景 ═══════","color":"light_purple","bold":true}]',
    ]
    wrappers = {}

    for i, s in enumerate(SCENES, 1):
        x, z = s["x"], s["z"]
        place.append(f"execute if score #trial kitpvp.game matches {i} run forceload add {x} {z} {x + SX - 1} {z + SZ - 1}")
        place.append(f"execute if score #trial kitpvp.game matches {i} run fill {x} {BASE_Y} {z} "
                     f"{x + SX - 1} {BASE_Y + SY - 1} {z + SZ - 1} minecraft:air")
        place.append(f"execute if score #trial kitpvp.game matches {i} run place template kitpvp:trial_{s['key']} {x} {BASE_Y} {z}")

        rx, ry, rz = s["spawn"]
        spawn.append(f"execute if score @s kitpvp.trial matches {i} run tp @s "
                     f"{x + rx} {BASE_Y + ry} {z + rz} {s['yaw']} 0")

        leave.append(f"execute if score @s kitpvp.trial matches {i} run forceload remove {x} {z} {x + SX - 1} {z + SZ - 1}")

        menu.append(
            'tellraw @s [{"text":"[ %s ]","color":"aqua","bold":true,'
            '"clickEvent":{"action":"run_command","value":"/function kitpvp:trial/enter_%s"},'
            '"hoverEvent":{"action":"show_text","contents":[{"text":"%s","color":"gray"}]}}]'
            % (s["name"], s["key"], s["desc"])
        )
        wrappers[s["key"]] = [
            f"# 进入试炼·{s['name']}（由 tools/gen_trial.py 生成）",
            f"scoreboard players set #trial kitpvp.game {i}",
            "function kitpvp:trial/enter",
        ]

    menu.append('tellraw @s [{"text":"[ 返回 ]","color":"gray","clickEvent":{"action":"run_command",'
                '"value":"/function kitpvp:debug/on"},"hoverEvent":{"action":"show_text",'
                '"contents":[{"text":"回到 debug 菜单","color":"gray"}]}}]')
    menu.append('tellraw @s [{"text":"═══════════════════════","color":"light_purple","bold":true}]')

    w(FUNCS / "trial/place.mcfunction", place)
    w(FUNCS / "trial/spawn.mcfunction", spawn)
    w(FUNCS / "trial/leave.mcfunction", leave + ["", "tag @s remove kitpvp.in_trial",
                                                 "scoreboard players set @s kitpvp.trial 0",
                                                 "function kitpvp:lobby/enter"])
    w(FUNCS / "debug/trial.mcfunction", menu)
    for key, lines in wrappers.items():
        w(FUNCS / f"trial/enter_{key}.mcfunction", lines)

    # 清掉表里已经没有的场景包装函数
    for p in (FUNCS / "trial").glob("enter_*.mcfunction"):
        key = p.stem[len("enter_"):]
        header = p.read_text(encoding="utf-8").split("\n", 1)[0]
        if key not in wrappers and "由 tools/gen_trial.py 生成" in header:
            if check:
                print("[FAIL] obsolete " + p.name)
                ok = False
            else:
                p.unlink()
    if not (FUNCS / "trial/enter_go.mcfunction").is_file():
        print("[FAIL] missing manual entry trial/enter_go.mcfunction")
        ok = False
    return ok


def main(argv):
    check = "--check" in argv
    ok = True
    for s in SCENES:
        root = s["build"]().to_nbt()
        data = nt.nbt_bytes("", root)
        path = STRUCT / ("trial_%s.nbt" % s["key"])
        if check:
            import gzip
            if not path.exists() or gzip.decompress(path.read_bytes()) != data:
                print("[FAIL] " + path.name)
                ok = False
            continue
        import gzip
        if path.exists() and gzip.decompress(path.read_bytes()) == data:
            continue
        path.write_bytes(gzip.compress(data, compresslevel=6, mtime=0))
        print(f"写入 {path.name}: {len(root['blocks'][1].items)} 方块, {len(data)//1024} KiB")
    ok = gen_functions(check) and ok
    if check:
        print("[OK] 全部结构和场景函数与生成器一致" if ok else "[FAIL] 有不一致的结构或函数")
        return 0 if ok else 1
    if not ok:
        return 1
    print(f"写入 {len(SCENES)} 个场景的 place / spawn / leave / 菜单函数")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
