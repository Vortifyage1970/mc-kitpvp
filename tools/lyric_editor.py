"""Local All My People cue editor. Run lyric_editor.cmd on Windows."""
import base64
from datetime import datetime
from http.server import BaseHTTPRequestHandler, HTTPServer
import json
import os
from pathlib import Path
import re
import secrets
import webbrowser

from gen_lyrics import LAST, OUTDIR, ROOT, SPEED, parse, render

SOURCE = ROOT / "lyrics/all_my_people.txt"
TARGET = OUTDIR / "tick.mcfunction"
LIMIT = LAST * 1000 // (SPEED * 20)
KEY = secrets.token_urlsafe(24)


def samples(names):
    # Resolve only the six vanilla instruments on this machine.
    roots = [Path("D:/Minecraft/.minecraft/assets"),
             Path(os.getenv("APPDATA", ".")) / ".minecraft/assets"]
    if os.getenv("MC_ASSETS"):
        roots.insert(0, Path(os.environ["MC_ASSETS"]))
    found = {}
    for root in roots:
        indexes = root / "indexes"
        for path in dict.fromkeys([indexes / "5.json", *indexes.glob("*.json")]):
            if not path.exists():
                continue
            objects = json.loads(path.read_text("utf8")).get("objects", {})
            for name in names - found.keys():
                key = {"bass": "bassattack", "basedrum": "bd"}.get(name, name)
                h = objects.get(f"minecraft/sounds/note/{key}.ogg", {}).get("hash", "")
                if not re.fullmatch("[a-f0-9]{40}", h):
                    continue
                asset = root / "objects" / h[:2] / h
                if asset.is_file():
                    found[name] = base64.b64encode(asset.read_bytes()).decode("ascii")
            if len(found) == len(names):
                return found
    return found


def song():
    notes = []
    for path in (OUTDIR.parent / "notes").glob("*.mcfunction"):
        # NBS score advances before both the lyric and note functions run.
        tick = max(0, (int(path.stem) * 80 + SPEED - 1) // SPEED - 1)
        for line in path.read_text("utf8").splitlines():
            if line.startswith("playsound minecraft:block.note_block."):
                parts = line.split()
                notes.append([tick * 50, parts[1].split(".")[-1], float(parts[7]), float(parts[8])])
    return {"notes": sorted(notes), "samples": samples({n[1] for n in notes}), "limit": LIMIT}


def read_rows():
    return [[round(t * 1000), s] for t, s in parse(SOURCE, 0) if s and s != "-"]


def save(rows, expected):
    old = SOURCE.read_bytes()
    if old != expected:
        raise ValueError("歌词已被其他窗口修改，请先导出草稿，再刷新页面。")
    if not isinstance(rows, list) or not 1 <= len(rows) <= 300:
        raise ValueError("请保留 1 到 300 行歌词。")
    comments = [s for s in old.decode("utf8").splitlines() if s.startswith("#")]
    lines = []
    items = []
    prev = -1
    for i, (ms, text) in enumerate(rows, 1):
        if type(ms) is not int or not prev < ms <= LIMIT:
            raise ValueError(f"第 {i} 行超出播放范围或未按时间递增。")
        if not isinstance(text, str) or not text.strip() or text.strip() == "-" or len(text) > 500 or len(text.splitlines()) != 1:
            raise ValueError(f"请检查第 {i} 行歌词。")
        prev = ms
        lines.append(f"[00:{ms/1000:06.3f}] {text.strip()}")
        items.append((ms / 1000, text.strip()))
    source = ("\n".join(comments + lines) + "\n").encode()
    target = render(items).encode()
    backup = ROOT / "out/lyric-backups" / datetime.now().strftime("%Y%m%d-%H%M%S-%f")
    backup.mkdir(parents=True)
    (backup / SOURCE.name).write_bytes(old)
    (backup / TARGET.name).write_bytes(TARGET.read_bytes())
    try:
        for path, data in [(SOURCE, source), (TARGET, target)]:
            tmp = path.with_suffix(path.suffix + ".tmp")
            tmp.write_bytes(data)
            tmp.replace(path)
    except OSError:
        SOURCE.write_bytes(old)
        raise
    return source, backup.relative_to(ROOT).as_posix()


class Handler(BaseHTTPRequestHandler):
    def reply(self, obj, status=200):
        body = json.dumps(obj, ensure_ascii=False).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        if self.path != "/":
            return self.send_error(404)
        html = Path(__file__).with_suffix(".html").read_text("utf8")
        data = dict(self.server.song, rows=read_rows(), token=KEY)
        page = html.replace("/*DATA*/", json.dumps(data, ensure_ascii=False).replace("<", "\\u003c")).encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(page)

    def do_POST(self):
        if self.path != "/save" or self.headers.get("X-Lyric-Key") != KEY:
            return self.send_error(403)
        try:
            n = int(self.headers.get("Content-Length", 0))
            if not 0 < n <= 500000:
                raise ValueError("无效的文件大小")
            self.server.source, folder = save(json.loads(self.rfile.read(n)), self.server.source)
            self.reply({"backup": folder})
        except (ValueError, TypeError, OSError) as exc:
            self.reply({"error": str(exc)}, 400)


if __name__ == "__main__":
    with HTTPServer(("127.0.0.1", 0), Handler) as server:
        server.song = song()
        server.source = SOURCE.read_bytes()
        url = f"http://127.0.0.1:{server.server_port}/"
        print("打开", url, "，编辑时请保留此窗口，按 Ctrl+C 退出。")
        webbrowser.open(url)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass
