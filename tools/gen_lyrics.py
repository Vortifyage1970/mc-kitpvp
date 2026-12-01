#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""歌词生成器（照 rumbling/雨爱的写法：schedule 串联 + tellraw 聊天框）。

歌词文件格式 `lyrics/all_my_people.txt`（UTF-8）：
    # 注释行忽略
    [00:12.50] 第一句
    00:16.00|也可以这样写
    [00:20] 秒的小数可省
    [00:24.00] -        ← 只要一条空行/分隔

生成到 src/data/kitpvp/functions/music/all_my_people/lyric/：
    ev_001…ev_NNN   每句一条 tellraw + schedule 下一句
    start / clear / stop

只有带 tag `kitpvp.amp_lyric` 的玩家看得到（tellraw @a[tag=...]），所以领域是私人的。

用法：
    python tools/gen_lyrics.py                        # 默认 lyrics/all_my_people.txt
    python tools/gen_lyrics.py my.txt --offset 0.15   # 整体延后 0.15 秒
    python tools/gen_lyrics.py --color gold --prefix "♪ "
"""
import argparse
import json
import re
import sys
from pathlib import Path

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

ROOT = Path(__file__).resolve().parents[1]
OUTDIR = ROOT / "src/data/kitpvp/functions/music/all_my_people/lyric"
NS = "kitpvp:music/all_my_people/lyric"
TS = re.compile(r"^\[?(\d{1,2}):(\d{2})(?:[.:](\d{1,3}))?\]?\s*(?:\||\s)\s*(.*)$")


def wr(p: Path, s: str):
    open(p, "w", encoding="utf-8", newline="\n").write(s if s.endswith("\n") else s + "\n")


def parse(path, offset):
    items = []
    for raw in path.read_text(encoding="utf-8").splitlines():
        s = raw.strip()
        if not s or s.startswith("#"):
            continue
        m = TS.match(s)
        if not m:
            print("!! 跳过无法解析的行:", raw)
            continue
        mm, ss, frac, text = m.groups()
        sec = int(mm) * 60 + int(ss) + (int(frac) / (10 ** len(frac)) if frac else 0)
        items.append((max(0.0, sec + offset), text.strip()))
    items.sort(key=lambda x: x[0])
    return items


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("lyrics", nargs="?", default="lyrics/all_my_people.txt")
    ap.add_argument("--offset", type=float, default=0.0)
    ap.add_argument("--color", default="light_purple")
    ap.add_argument("--prefix", default="♪ ")
    a = ap.parse_args()

    p = Path(a.lyrics)
    if not p.is_absolute():
        p = ROOT / p
    if not p.exists():
        print("找不到歌词文件:", p, "（格式见脚本顶部）")
        raise SystemExit(1)

    items = parse(p, a.offset)
    if not items:
        print("歌词文件里没有可用行")
        raise SystemExit(1)

    OUTDIR.mkdir(parents=True, exist_ok=True)
    for old in OUTDIR.glob("ev_*.mcfunction"):
        old.unlink()

    names = ["ev_%03d" % (i + 1) for i in range(len(items))]
    for i, (sec, text) in enumerate(items):
        body = []
        if text and text != "-":
            comp = {"text": a.prefix + text + " ♪", "color": a.color, "bold": True}
            body.append("tellraw @a[tag=kitpvp.amp_lyric] "
                        + json.dumps(comp, ensure_ascii=False, separators=(",", ":")))
        else:
            body.append('tellraw @a[tag=kitpvp.amp_lyric] {"text":" ","color":"white"}')
        if i + 1 < len(items):
            delta = max(1, int(round((items[i + 1][0] - sec) * 20)))
            body.append("schedule function %s/%s %dt replace" % (NS, names[i + 1], delta))
        wr(OUTDIR / (names[i] + ".mcfunction"), "\n".join(body))

    clears = "\n".join("schedule clear %s/%s" % (NS, n) for n in names)
    wr(OUTDIR / "clear.mcfunction",
       "# 清掉链上所有还没发射的 schedule（不动 tag）\n" + clears)
    wr(OUTDIR / "start.mcfunction",
       "# 起播歌词：摘掉旧 tag → 清旧链 → 认领自己 → 排第一句\n"
       "tag @a remove kitpvp.amp_lyric\n"
       "tag @s add kitpvp.amp_lyric\n"
       "function %s/clear\n"
       "schedule function %s/%s 1t replace" % (NS, NS, names[0]))
    wr(OUTDIR / "stop.mcfunction",
       "# 停播歌词：清链 + 摘 tag\nfunction %s/clear\ntag @a remove kitpvp.amp_lyric" % NS)

    print("歌词行:", len(items), "| 首句 %.2fs | 末句 %.2fs | ev_ 文件 %d 个"
          % (items[0][0], items[-1][0], len(items)))
    print("已写", OUTDIR.relative_to(ROOT).as_posix())


if __name__ == "__main__":
    main()
