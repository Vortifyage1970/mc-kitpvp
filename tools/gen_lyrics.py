#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""歌词生成器：把带时间戳的歌词文件编译成 dispatch.mcfunction。

歌词文件格式（`lyrics/all_my_people.txt`，UTF-8）：
    # 以 # 开头的行是注释，空行忽略
    [00:12.50] 第一句
    [00:16.00] 第二句
    00:20.10|也可以写成这样
    [00:24] 秒的小数可以省略
    [00:28.00] 空歌词（只清屏） → 写一个 - 号

规则：
  · 时间是「歌曲开始后的秒数」，按 20 刻/秒 换算成刻；
  · 每句生成 `title @s actionbar {"text":"...","color":"white"}`，在那一刻清掉上一句；
  · 同一时刻多句会合并成一行（用 \\n 换行）；
  · 自动生成 0 刻的清屏，避免残留。

用法：
    python tools/gen_lyrics.py                       # 用默认 lyrics/all_my_people.txt
    python tools/gen_lyrics.py my.txt --offset 0.15  # 微调整体偏移（秒）
    python tools/gen_lyrics.py --color gold
输出：src/data/kitpvp/functions/music/all_my_people/lyric/dispatch.mcfunction
"""
import argparse
import json
import re
import sys
from pathlib import Path

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "src/data/kitpvp/functions/music/all_my_people/lyric/dispatch.mcfunction"
TS = re.compile(r"^\[?(\d{1,2}):(\d{2})(?:[.:](\d{1,3}))?\]?\s*(?:\||\s)\s*(.*)$")


def parse(path: Path, offset: float):
    lines = []
    for raw in path.read_text(encoding="utf-8").splitlines():
        s = raw.strip()
        if not s or s.startswith("#"):
            continue
        m = TS.match(s)
        if not m:
            print("!! 跳过无法解析的行:", raw)
            continue
        mm, ss, frac, text = m.groups()
        sec = int(mm) * 60 + int(ss)
        if frac:
            sec += int(frac) / (10 ** len(frac))
        tick = int(round((sec + offset) * 20))
        lines.append((max(tick, 0), text.strip()))
    return lines


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("lyrics", nargs="?", default="lyrics/all_my_people.txt")
    ap.add_argument("--offset", type=float, default=0.0)
    ap.add_argument("--color", default="white")
    a = ap.parse_args()

    p = Path(a.lyrics)
    if not p.is_absolute():
        p = ROOT / p
    if not p.exists():
        print("找不到歌词文件:", p)
        print("先建一个，格式见 tools/gen_lyrics.py 顶部说明。")
        raise SystemExit(1)

    items = parse(p, a.offset)
    by_tick = {}
    for t, text in items:
        by_tick.setdefault(t, []).append(text)

    out = ["# 由 tools/gen_lyrics.py 生成，别手改（改 lyrics/*.txt 后重跑）",
           "# 每刻推进由 lyric/tick.mcfunction 负责，这里只按时间轴派发"]
    out.append('execute if score @s kitpvp.amp_lyr_t matches 0 run title @s actionbar {"text":"","color":"white"}')
    for t in sorted(by_tick):
        if t == 0:
            continue
        txt = "\n".join(x for x in by_tick[t]) or ""
        comp = {"text": txt, "color": a.color}
        out.append('execute if score @s kitpvp.amp_lyr_t matches %d run title @s actionbar %s'
                   % (t, json.dumps(comp, ensure_ascii=False, separators=(",", ":"))))
    open(OUT, "w", encoding="utf-8", newline="\n").write("\n".join(out) + "\n")
    print("歌词行:", len(items), "| 时刻:", len(by_tick), "| 最后一句在第", max(by_tick) if by_tick else 0, "刻")
    print("已写", OUT.relative_to(ROOT).as_posix())


if __name__ == "__main__":
    main()
