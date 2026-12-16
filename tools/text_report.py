#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""玩家可见文本清单生成器（清 AI slop 用）。

扫描 src/data/kitpvp/functions/**/*.mcfunction 里的：
  tellraw / title·subtitle·actionbar / bossbar name / display.Name / Lore / CustomName
输出：
  out/reports/TEXT-SLOP-REVIEW.md   手写文案（生成文件已排除）+ 生成文案的改动入口
  out/reports/TEXT-INVENTORY.md     逐文件逐行全量
  out/reports/text-inventory.csv    明细表（file,line,kind,subsystem,generated,text）

用法: python tools/text_report.py
"""
import csv
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

ROOT = Path(__file__).resolve().parents[1]
REPORTS = ROOT / "out/reports"
REPORTS.mkdir(parents=True, exist_ok=True)
FUNC = ROOT / "src/data/kitpvp/functions"
TEXT_RE = re.compile(r'"text"\s*:\s*"((?:[^"\\]|\\.)*)"')
LORES = re.compile(r"Lore:\[(.*?)\]\}", re.S)
WORDY = re.compile(r"[A-Za-z\u3400-\u9fff]")
GEN = re.compile(r"(name_refresh|pity_name_\d+|^kit/info/|^skill/sun/noise/|^music/|^debug/)")
NAME_RE = re.compile(r"(?:display:\{[^}]*?)?(?:Name|CustomName):('(?:[^']*)'|\"(?:[^\"]*)\")")


def unesc(v):
    try:
        return json.loads('"%s"' % v)
    except Exception:
        return v


def texts(s):
    return [unesc(m.group(1)) for m in TEXT_RE.finditer(s)]


def sub(rel):
    p = rel.split("/")
    if rel.startswith("kit/info/"):
        return "职业卡片"
    if rel.startswith("kit/list/"):
        return "职业列表菜单"
    for k, v in (("lobby/", "大厅"), ("game/", "对局流程"), ("map/", "地图"), ("debug/", "调试（正式服无关）")):
        if rel.startswith(k):
            return v
    if rel.startswith("skill/"):
        return "技能·" + p[1]
    return p[0]


rows = []
for f in sorted(FUNC.rglob("*.mcfunction")):
    rel = f.relative_to(FUNC).as_posix()
    for n, line in enumerate(f.read_text(encoding="utf-8").splitlines(), 1):
        s = line.strip()
        if not s or s.startswith("#"):
            continue
        kinds, pieces = [], []
        if s.startswith("tellraw") or " run tellraw " in s:
            kinds.append("tellraw")
            pieces += texts(s)
        if "title @" in s or "run title " in s:
            kinds.append("title")
            pieces += texts(s)
        if "bossbar set" in s and " name " in s:
            kinds.append("bossbar")
            pieces += texts(s)
        for m in NAME_RE.finditer(s):
            kinds.append("item-name")
            pieces += texts(m.group(1))
        for lm in LORES.finditer(s):
            kinds.append("item-lore")
            pieces += texts(lm.group(1))
        if not kinds:
            continue
        prose = [x.strip() for x in pieces if x.strip() and WORDY.search(x)]
        rows.append({"file": rel, "line": n, "kind": "/".join(sorted(set(kinds))),
                     "sub": sub(rel), "gen": bool(GEN.search(rel)), "prose": prose})

with open(REPORTS / "text-inventory.csv", "w", encoding="utf-8", newline="") as fh:
    wr = csv.writer(fh)
    wr.writerow(["file", "line", "kind", "subsystem", "generated", "text"])
    for r in rows:
        wr.writerow([r["file"], r["line"], r["kind"], r["sub"], int(r["gen"]), "".join(r["prose"])])

hand = [r for r in rows if not r["gen"] and r["prose"]]
gen = [r for r in rows if r["gen"] and r["prose"]]
uniq = defaultdict(lambda: {"n": 0, "loc": []})
for r in hand:
    j = "".join(r["prose"]).strip()
    if len(j) < 2:
        continue
    uniq[j]["n"] += 1
    uniq[j]["loc"].append("%s:%d" % (r["file"], r["line"]))

by_sub = Counter()
for r in hand:
    by_sub[r["sub"]] += 1

md = ["# 清 AI slop：玩家可见文案总表\n",
      "`python tools/text_report.py` 生成。覆盖 tellraw / title·subtitle·actionbar / bossbar name / "
      "物品 Name·Lore / 实体 CustomName。\n",
      "\n## 0. 总量\n", "| 项 | 数量 |\n|---|---|",
      "| 手写文案行 | %d |" % len(hand), "| 去重文案 | %d |" % len(uniq),
      "| 生成文案行（卡片/HUD 表/歌词） | %d |" % len(gen),
      "\n## 1. 按子系统\n", "| 子系统 | 条数 |\n|---|---|"]
for s, v in by_sub.most_common():
    md.append("| %s | %d |" % (s, v))
md += ["\n## 2. 去重文案（按出现次数）\n", "| 文案 | 次数 | 位置（前 3 处） |\n|---|---|---|"]
for t, u in sorted(uniq.items(), key=lambda kv: (-kv[1]["n"], kv[0])):
    md.append("| %s | %d | %s |" % (t.replace("|", "\\|"), u["n"], "<br>".join(u["loc"][:3])))
md += ["\n## 3. 生成文案改这里（直接改 .mcfunction 会被覆盖）\n",
       "| 位置 | 内容 |\n|---|---|",
       "| `tools/gen_cards.py` 第 141 行 `KITS = [` | 43 张职业卡的简介/技能/概率等文案 |",
       "| `kit/info/chaos`、`kit/info/enchanter`、`kit/info/tainted_enchanter` | 手维护卡片，直接改 |",
       "| `skill/*/name_refresh`、`skill/tainted_enchanter/pity_name_*` | bossbar 标题大表 |",
       "| `skill/sun/noise/*`、`music/*` | 素材/歌词 |",
       "\n## 4. 逐文件明细\n"]
cur = None
for r in hand:
    if r["file"] != cur:
        cur = r["file"]
        md.append("\n### `%s`（%s）\n" % (cur, r["sub"]))
    md.append("- L%d `%s` — %s" % (r["line"], r["kind"], "".join(r["prose"])))
open(REPORTS / "TEXT-SLOP-REVIEW.md", "w", encoding="utf-8", newline="\n").write("\n".join(md) + "\n")

full = ["# 玩家可见文本 · 逐行全量\n"]
cur = None
for r in rows:
    if r["file"] != cur:
        cur = r["file"]
        full.append("\n## `%s`\n" % cur)
    full.append("- L%d `%s`%s — %s" % (r["line"], r["kind"], "（生成）" if r["gen"] else "", "".join(r["prose"])))
open(REPORTS / "TEXT-INVENTORY.md", "w", encoding="utf-8", newline="\n").write("\n".join(full) + "\n")
print("手写文案行:", len(hand), "| 去重:", len(uniq), "| 生成行:", len(gen))
