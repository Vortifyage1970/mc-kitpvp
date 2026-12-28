"""Local editor. Run tools/card_editor.cmd or python tools/card_editor.py."""
import csv
import io
import json
import secrets
import webbrowser
from http.server import BaseHTTPRequestHandler, HTTPServer
from gen_cards import ROOT, generate

SOURCE = ROOT / "tools/cards.psv"
HTML = ROOT / "tools/card_editor.html"
TOKEN = secrets.token_hex(16)


def read():
    with SOURCE.open(encoding="utf8") as f:
        return list(csv.reader(f, delimiter="|"))


def save(old, row):
    rows = read()
    index = next(i for i,r in enumerate(rows) if r[0] == old[0])
    if rows[index] != old:
        raise ValueError("文件已被修改，请先复制草稿再刷新。")
    if not isinstance(row,list) or row[:3] != old[:3] or len(row)<15:
        raise ValueError("请至少填写一条数值详情。")
    if any(not isinstance(v,str) or any(ord(c)<32 for c in v) for v in row):
        raise ValueError("单行文字中不能有换行或控制字符。")
    if not all(v.strip() for v in row[6:9]+row[14:]):
        raise ValueError("文案不能为空。")
    if row[3] not in ("异","拳") and not 0<=float(row[3])<=999:
        raise ValueError("伤害超出范围。")
    if not 0<=float(row[9])<=99 or not 0<=int(row[4])<=100 or row[5] not in list("12345"):
        raise ValueError("检查攻速、护甲和难度。")
    if any(x not in ["",*'012345'] for x in row[11:14]) or bool(row[10])!=bool(row[11]):
        raise ValueError("请同时设置特色名称和星级。")
    before = generate(rows)
    rows[index] = row
    outputs = generate(rows)
    buf = io.StringIO()
    csv.writer(buf, delimiter="|", lineterminator="\n").writerows(rows)
    files = {p:("\n".join(lines)+"\n").encode() for p,lines in outputs.items() if lines!=before[p]}
    files[SOURCE] = buf.getvalue().encode()
    changed = {p:p.read_bytes() for p,data in files.items() if p.read_bytes()!=data}
    try:
        for p in changed:
            p.write_bytes(files[p])
    except OSError:
        for p,data in changed.items():
            p.write_bytes(data)
        raise


class Editor(BaseHTTPRequestHandler):
    def reply(self, data, status=200, mime="application/json"):
        if not isinstance(data,bytes):
            data=json.dumps(data).encode()
        self.send_response(status)
        self.send_header("Content-Type",mime+"; charset=utf-8")
        self.send_header("Cache-Control","no-store")
        self.send_header("Content-Length",str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        if self.path=="/":
            self.reply(HTML.read_bytes().replace(b"__TOKEN__", TOKEN.encode()),mime="text/html")
        elif self.path=="/cards":
            self.reply(read())
        else:
            self.send_error(404)

    def do_POST(self):
        if self.path!="/save" or self.headers.get("X-Token")!=TOKEN or self.headers.get("Origin")!=self.server.url:
            return self.send_error(403)
        try:
            size=int(self.headers["Content-Length"])
            if not 0<size<=65536:
                raise ValueError("内容过长")
            data=json.loads(self.rfile.read(size))
            save(data["old"],data["row"])
            self.reply(True)
        except Exception as exc:
            self.reply(str(exc) or "请检查输入",400)


if __name__=="__main__":
    with HTTPServer(("127.0.0.1",0),Editor) as server:
        server.url="http://127.0.0.1:"+str(server.server_port)
        print("职业卡编辑器",server.url,"  关闭此窗口停止服务")
        webbrowser.open(server.url)
        server.serve_forever()
