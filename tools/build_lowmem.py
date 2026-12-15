"""构建可选的低内存数据包。原图保留在 src，输出仅写 out/kitpvp-lowmem.zip。"""
from __future__ import annotations

import gzip
import re
import tempfile
import zipfile
from pathlib import Path

from nbt_tool import nbt_bytes, read_nbt

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "src"
PACK = SRC / "data/kitpvp"
PLACE = re.compile(r"place template kitpvp:(\w+) (-?\d+) (-?\d+) (-?\d+)")


def compact(path: Path, origin: tuple[int, int, int]):
    name, root = read_nbt(path)
    blocks = root["blocks"][1]
    size = tuple(root["size"][1])
    if size != (48, 48, 48) or "palette" not in root or len(root["entities"][1]):
        return [], None, 0
    air = {i for i, entry in enumerate(root["palette"][1])
           if entry == {"Name": (8, "minecraft:air")}}
    if not air:
        return [], None, 0
    # 只压缩完整的 8×8 空气柱顶部。缺失格、结构空位和带 NBT 的记录不能用 fill 代替。
    positions = set()
    for b in blocks:
        pos = tuple(b["pos"][1])
        if pos in positions or not all(0 <= i < 48 for i in pos):
            raise ValueError(f"{path.name}: invalid position {pos}")
        positions.add(pos)
    empties = {tuple(b["pos"][1]) for b in blocks
               if b["state"][1] in air and set(b) == {"state", "pos"}}
    removed = set()
    commands = []
    ox, oy, oz = origin
    for x in range(0, 48, 8):
        for z in range(0, 48, 8):
            y = 48
            while y > 1 and all((i, y - 1, k) in empties
                                for i in range(x, x + 8) for k in range(z, z + 8)):
                y -= 1
            if 48 - y < 8:
                continue
            commands.append(f"fill {ox+x} {oy+y} {oz+z} {ox+x+7} {oy+47} {oz+z+7} minecraft:air")
            removed.update((i, j, k) for i in range(x, x + 8) for j in range(y, 48)
                           for k in range(z, z + 8))
    if not removed:
        return [], None, 0
    blocks.items = [b for b in blocks if tuple(b["pos"][1]) not in removed]
    if not removed <= empties or len(blocks) + len(removed) != len(positions):
        raise ValueError(f"{path.name}: invalid air replacement")
    return commands, gzip.compress(nbt_bytes(name, root), compresslevel=6, mtime=0), len(removed)


def build():
    dest = ROOT / "out/kitpvp-lowmem.zip"
    dest.parent.mkdir(exist_ok=True)
    modified = {}
    total = 0
    used = set()
    for restore in sorted((PACK / "functions/map").glob("*/restore.mcfunction")):
        lines = []
        count = 0
        for line in restore.read_text(encoding="utf-8").splitlines():
            match = PLACE.fullmatch(line)
            if match:
                template = PACK / "structures" / (match[1] + ".nbt")
                if template in used:
                    raise ValueError(f"shared template: {template}")
                used.add(template)
                fills, data, saved = compact(template, tuple(map(int, match.groups()[1:])))
                if data:
                    lines.extend(fills)
                    modified[template] = data
                    count += saved
            lines.append(line)
        if count:
            modified[restore] = ("\n".join(lines) + "\n").encode("utf-8")
        print(f"{restore.parent.name}: {count:,}", flush=True)
        total += count
    with tempfile.TemporaryDirectory(dir=dest.parent) as tmp:
        output = Path(tmp) / dest.name
        with zipfile.ZipFile(output, "w", zipfile.ZIP_DEFLATED) as pack:
            for path in sorted(SRC.rglob("*")):
                if not path.is_file():
                    continue
                member = path.relative_to(SRC).as_posix()
                if path in modified:
                    pack.writestr(member, modified[path])
                else:
                    pack.write(path, member)
        output.replace(dest)
    print(f"{dest}: {total:,} air records replaced")


if __name__ == "__main__":
    build()
