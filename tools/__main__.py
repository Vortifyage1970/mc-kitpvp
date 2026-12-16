"""Run project tools from the repository root with python tools."""
import argparse
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent


def run(script, *args):
    result = subprocess.run([sys.executable, "-B", "-X", "utf8", str(HERE / script), *args],
                            cwd=HERE.parent)
    if result.returncode:
        raise SystemExit(result.returncode)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("check", help="静态检查和队伍映射校验")
    commands.add_parser("index", help="刷新 ai-content/01 文件索引")
    commands.add_parser("text", help="在 out/reports 生成文案报告")
    build = commands.add_parser("build", help="打包低内存版或完整模板版")
    modes = build.add_mutually_exclusive_group()
    modes.add_argument("--full", action="store_true", help="打包完整模板版")
    modes.add_argument("--check", action="store_true", help="只校验低内存模板")
    modes.add_argument("--install", action="store_true", help="重新生成 src 中的地图并打包")
    test = commands.add_parser("test", help="在临时世界运行无头服核心回归")
    test.add_argument("--maps", action="store_true", help="同时运行地图和堆占用测试")
    test.add_argument("--lowmem", action="store_true", help="使用已打包的低内存 ZIP")
    args = parser.parse_args()
    if args.command == "check":
        run("gen_team_files.py")
        run("check.py")
    elif args.command == "build":
        flags = [flag for flag in ("--full", "--check", "--install") if getattr(args, flag[2:])]
        run("build_lowmem.py", *flags)
    elif args.command == "test":
        flags = [] if args.maps else ["--core-only"]
        if args.lowmem:
            flags.append("--lowmem")
        run("bench_restore.py", *flags)
    elif args.command == "index":
        run("gen_structure.py")
    elif args.command == "text":
        run("text_report.py")


if __name__ == "__main__":
    main()
