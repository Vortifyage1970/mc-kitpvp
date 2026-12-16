#!/usr/bin/env python3
"""重新扫描 src/，把目录树写回 ai-content/01-file-structure.md 的代码块。

用法：
    python tools/gen_structure.py

目录和标题均由此脚本维护。
"""
from __future__ import annotations

import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "src"
DOC = ROOT / "ai-content" / "01-file-structure.md"


def tree_lines(dirpath: Path, prefix: str = "") -> list[str]:
    entries = sorted(
        os.listdir(dirpath),
        key=lambda n: (not os.path.isdir(dirpath / n), n.lower()),
    )
    lines: list[str] = []
    for i, name in enumerate(entries):
        last = i == len(entries) - 1
        lines.append(prefix + ("└─" if last else "├─") + name)
        if os.path.isdir(dirpath / name):
            lines.extend(tree_lines(dirpath / name, prefix + ("    " if last else "│   ")))
    return lines


def build_tree() -> list[str]:
    return ["src/", *tree_lines(SRC)]


HEADER = [
    "# 数据包文件索引",
    "",
    "> 由 python tools/gen_structure.py 扫描 src/ 生成。文件变动后可重新生成，实际内容以 src/ 为准。",
    "",
]


def main() -> int:
    if not SRC.exists():
        print(f"找不到 {SRC}")
        return 1

    content = HEADER + ["```"] + build_tree() + ["```"]
    DOC.write_bytes(("\r\n".join(content) + "\r\n").encode("utf-8"))
    print(f"已重建 {DOC.name}：{len(content)} 行")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
