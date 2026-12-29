"""Build global All My People cues against the NBS playback score.
Use --clip-start 90 for a full-song LRC. --offset shifts cues in seconds.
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
    ap.add_argument("--clip-start", type=float, default=0.0)
    a = ap.parse_args()

    p = Path(a.lyrics)
    if not p.is_absolute():
        p = ROOT / p
    if not p.exists():
        print("找不到歌词文件:", p, "（格式见脚本顶部）")
        raise SystemExit(1)

    if a.clip_start < 0:
        ap.error("--clip-start must be non-negative")
    items = parse(p, 0)
    # 141 score units per server tick. Last note is 2040 * 80.
    cues = []
    for sec, text in items:
        if sec < a.clip_start or not text or text == "-":
            continue
        score = max(1, round((sec - a.clip_start + a.offset) * 2820))
        if score > 163200:
            continue
        comp = {"text": a.prefix + text + " ♪", "color": a.color, "bold": True}
        cues.append(f"execute if score @s nbs_allmypeopl matches {score}.. "
                    f"if score #prev nbs_allmypeopl matches ..{score-1} run tellraw @a "
                    + json.dumps(comp, ensure_ascii=False, separators=(",", ":")))
    if not cues:
        ap.error("No lyrics in the selected clip")
    OUTDIR.mkdir(parents=True, exist_ok=True)
    cues.append("scoreboard players operation #prev nbs_allmypeopl = @s nbs_allmypeopl")
    wr(OUTDIR / "tick.mcfunction", "\n".join(cues))
    print(len(cues)-1, "cues")


if __name__ == "__main__":
    main()
