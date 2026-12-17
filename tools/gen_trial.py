#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""生成四张「试炼场地」结构模板（1.20.1 StructureTemplate，.nbt）。

用法：
    python tools/gen_trial.py            # 写入 src/data/kitpvp/structures/trial_*.nbt
    python tools/gen_trial.py --check    # 只校验是否能重建出一致的结果

四张图都是 40×14×40，风格统一（草地 + 石基 + 树林 + 灯笼），
由 trial/enter 里的 fill + place template 摆放，坐标见 trial/place.mcfunction。
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import nbt_tool as nt  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "src/data/kitpvp/structures"

SX, SY, SZ = 40, 14, 40
DATAVERSION = 3465


def K(name, **props):
    """调色板键：("minecraft:stone", ()) / ("minecraft:oak_log", (("axis","y"),))"""
    return (name, tuple(sorted(props.items())))


# ---- 常用方块 -------------------------------------------------------------
AIR = K("minecraft:air")
STONE = K("minecraft:stone")
ANDESITE = K("minecraft:andesite")
COBBLE = K("minecraft:cobblestone")
STONE_BRICKS = K("minecraft:stone_bricks")
SMOOTH_BRICKS = K("minecraft:smooth_stone")
GRAVEL = K("minecraft:gravel")
DIRT = K("minecraft:dirt")
COARSE = K("minecraft:coarse_dirt")
GRASS = K("minecraft:grass_block")
SAND = K("minecraft:sand")
PATH = K("minecraft:gravel")
WATER = K("minecraft:water", level="0")
FARMLAND = K("minecraft:farmland", moisture="7")
OAK_LOG = K("minecraft:oak_log", axis="y")
OAK_PLANKS = K("minecraft:oak_planks")
OAK_LEAVES = K("minecraft:oak_leaves", persistent="true")
SPRUCE_LOG = K("minecraft:spruce_log", axis="y")
SPRUCE_LEAVES = K("minecraft:spruce_leaves", persistent="true")
OAK_FENCE = K("minecraft:oak_fence")
LANTERN = K("minecraft:lantern", hanging="false")
GLASS = K("minecraft:glass")
IRON_BARS = K("minecraft:iron_bars")
TARGET = K("minecraft:target")
HAY = K("minecraft:hay_block", axis="y")
COMPOSTER = K("minecraft:composter")
BARREL = K("minecraft:barrel", facing="up")
OAK_GATE = K("minecraft:oak_fence_gate")
POPPY = K("minecraft:poppy")
DANDELION = K("minecraft:dandelion")
AZALEA = K("minecraft:azalea_leaves", persistent="true")


def concrete(color):
    return K("minecraft:%s_concrete" % color)


# ---- 体素网格 -------------------------------------------------------------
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

    def disc(self, cx, cz, y, r, block, inner=0):
        rr = r * r
        ii = inner * inner
        rng = int(r) + 1
        for dx in range(-rng, rng + 1):
            for dz in range(-rng, rng + 1):
                d = dx * dx + dz * dz
                if ii <= d <= rr:
                    self.set(int(cx) + dx, y, int(cz) + dz, block)

    def ring_wall(self, cx, cz, y0, y1, r, block):
        rr = r * r
        rng = int(r) + 1
        for dx in range(-rng, rng + 1):
            for dz in range(-rng, rng + 1):
                d = dx * dx + dz * dz
                if (r - 0.7) ** 2 <= d <= rr:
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
                "pos": (9, nt._L(3, [pos[0], pos[1], pos[2]])),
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
    """稳定的伪随机 0..99，保证每次生成一致。"""
    v = (x * 73856093) ^ (z * 19349663) ^ (salt * 83492791)
    return abs(v) % 100


# ---- 公共零件 -------------------------------------------------------------
def base_ground(g, surface=GRASS, patch=COARSE, patch_rate=18):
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


def decorate_edges(g, block=OAK_LEAVES):
    """四边压一圈矮树篱，挡住视野里"图外什么都没有"。"""
    for i in range(SX):
        g.set(i, 3, 0, block)
        g.set(i, 3, SZ - 1, block)
        g.set(0, 3, i, block)
        g.set(SX - 1, 3, i, block)


def scatter_flowers(g, x0, z0, x1, z1, rate=7):
    for x in range(x0, x1):
        for z in range(z0, z1):
            if h(x, z, 11) < rate:
                g.set(x, 3, z, POPPY if h(x, z, 12) < 50 else DANDELION)


# ---- 1. 靶场 --------------------------------------------------------------
def build_range():
    g = Grid()
    base_ground(g)
    decorate_edges(g)

    # 靶道：中间一条碎石路
    g.box(18, 2, 3, 21, 2, SZ - 5, PATH)

    # 射击台（玩家站的那一头）
    g.box(13, 3, 3, 26, 3, 8, SMOOTH_BRICKS)
    for x, z in ((13, 3), (26, 3), (13, 8), (26, 8)):
        g.box(x, 4, z, x, 5, z, OAK_FENCE)
        g.set(x, 6, z, LANTERN)
    g.box(14, 6, 3, 25, 6, 3, OAK_PLANKS)          # 一小段遮檐
    g.box(14, 6, 3, 25, 6, 5, OAK_PLANKS)

    # 距离标线 + 标靶
    for dist, color in ((10, "white"), (15, "light_blue"), (20, "yellow"),
                        (25, "orange"), (30, "red")):
        z = 8 + dist
        g.box(12, 3, z, 27, 3, z, concrete(color))
        if dist % 10 == 0:
            g.box(19, 4, z, 20, 5, z, OAK_FENCE)
            g.box(19, 6, z, 20, 7, z, TARGET)
            g.set(18, 3, z, HAY)
            g.set(21, 3, z, HAY)

    # 两侧树 + 散花
    for x, z, s in ((5, 6, False), (34, 8, True), (6, 33, True), (33, 32, False)):
        tree(g, x, z, s)
    scatter_flowers(g, 3, 10, 17, SZ - 4)
    scatter_flowers(g, 23, 10, SZ - 3, SZ - 4)
    lantern_post(g, 12, 20)
    lantern_post(g, 27, 30)
    return g


# ---- 2. 小竞技场 ----------------------------------------------------------
def build_arena():
    g = Grid()
    base_ground(g, surface=GRASS, patch=DIRT, patch_rate=10)
    c = 19.5

    # 场心：沙地 + 石砖环 + 中央徽记
    g.disc(c, c, 2, 15.5, SMOOTH_BRICKS)
    g.disc(c, c, 2, 11.5, SAND)
    g.disc(c, c, 2, 3.5, concrete("red"), inner=0)
    for dx, dz in ((-6, -6), (6, -6), (-6, 6), (6, 6)):
        g.set(int(c) + dx, 3, int(c) + dz, concrete("blue"))

    # 围墙（2 格高）+ 顶部压一圈石砖
    g.ring_wall(c, c, 3, 4, 16.5, STONE_BRICKS)
    g.ring_wall(c, c, 5, 5, 16.5, SMOOTH_BRICKS)

    # 四根柱子 + 灯笼
    for dx, dz in ((0, -17), (0, 17), (-17, 0), (17, 0)):
        x, z = int(c) + dx, int(c) + dz
        g.box(x, 3, z, x, 8, z, STONE_BRICKS)
        g.set(x, 9, z, LANTERN)

    # 外部看台（三级台阶）
    for step, r in enumerate((18, 19, 20)):
        g.ring_wall(c, c, 3, 2 + step, r, cobble_step(step))
    # 角上树
    for x, z in ((3, 3), (36, 3), (3, 36), (36, 36)):
        tree(g, x, z, spruce=(x + z) % 2 == 0)
    scatter_flowers(g, 2, 2, 8, 8)
    return g


def cobble_step(step):
    return (COBBLE, STONE, ANDESITE)[step % 3]


# ---- 3. 农场 --------------------------------------------------------------
def build_farm():
    g = Grid()
    base_ground(g)
    decorate_edges(g, OAK_FENCE)

    # 四块田 + 中间水渠
    plots = ((6, 6), (22, 6), (6, 22), (22, 22))
    for px, pz in plots:
        for x in range(px, px + 10):
            for z in range(pz, pz + 10):
                edge = x in (px, px + 9) or z in (pz, pz + 9)
                g.set(x, 2, z, DIRT if edge else FARMLAND)
                if not edge:
                    g.set(x, 3, z, (K("minecraft:wheat", age="7")
                                    if h(x, z, 21) < 70 else K("minecraft:carrots", age="7")))
    # 水渠（十字）
    for x in range(6, 32):
        g.set(x, 2, 19, WATER)
    for z in range(6, 32):
        g.set(19, 2, z, WATER)

    # 谷仓（田东北角）
    g.box(30, 3, 4, 37, 6, 11, OAK_PLANKS)
    g.box(30, 7, 4, 37, 7, 11, STONE_BRICKS)
    g.box(32, 3, 4, 33, 4, 4, AIR)                 # 门口
    g.set(31, 3, 5, HAY)
    g.set(36, 3, 10, BARREL)

    # 农具 / 堆肥
    g.set(9, 3, 33, COMPOSTER)
    g.box(10, 3, 33, 11, 4, 33, HAY)
    g.set(30, 3, 30, COMPOSTER)

    for x, z, s in ((4, 15, False), (35, 20, False), (4, 34, True), (34, 34, True)):
        tree(g, x, z, s)
    lantern_post(g, 19, 14)
    lantern_post(g, 19, 34)
    lantern_post(g, 14, 19)
    return g


# ---- 4. 收容所 ------------------------------------------------------------
def build_sanctuary():
    g = Grid()
    base_ground(g, surface=GRASS, patch=COARSE, patch_rate=30)

    # 外壳：24×24 石砖墙，高 4；顶部玻璃顶
    x0, x1, z0, z1 = 8, 31, 8, 31
    for x in range(x0, x1 + 1):
        for z in range(z0, z1 + 1):
            edge = x in (x0, x1) or z in (z0, z1)
            if edge:
                g.box(x, 3, z, x, 6, z, STONE_BRICKS)
            g.set(x, 8, z, GLASS)
    # 铁栏窗
    for x in range(13, 27, 3):
        g.box(x, 4, z0, x, 5, z0, IRON_BARS)
        g.box(x, 4, z1, x, 5, z1, IRON_BARS)
    # 正门（南面两格宽）
    g.box(19, 3, z1, 20, 5, z1, AIR)
    g.set(19, 3, z1 - 1, OAK_GATE)

    # 内部：两道铁栏隔出三个隔间
    for z in (15, 22):
        for x in range(x0 + 1, x1):
            if (x + z) % 7 != 0:                   # 留出通路
                g.box(x, 3, z, x, 5, z, IRON_BARS)

    # 地面细节：碎石小径 + 隔间里的干草/水槽
    g.box(19, 2, z0 + 1, 20, 2, z1 - 1, SMOOTH_BRICKS)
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
    scatter_flowers(g, 2, 2, 7, 7)
    return g


BUILDERS = {
    "trial_range": build_range,
    "trial_arena": build_arena,
    "trial_farm": build_farm,
    "trial_sanctuary": build_sanctuary,
}


def main(argv):
    check = "--check" in argv
    ok = True
    for name, builder in sorted(BUILDERS.items()):
        root = builder().to_nbt()
        data = nt.nbt_bytes("", root)
        path = OUT / (name + ".nbt")
        if check:
            if not path.exists():
                print(f"[FAIL] 缺 {path.name}")
                ok = False
                continue
            import gzip
            same = gzip.decompress(path.read_bytes()) == data
            print(("[OK] " if same else "[FAIL] ") + path.name)
            ok = ok and same
            continue
        import gzip
        with gzip.open(path, "wb", compresslevel=6) as fh:
            fh.write(data)
        blocks = len(root["blocks"][1].items)
        print(f"写入 {path.name}: {blocks} 方块, {len(data) // 1024} KiB")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
