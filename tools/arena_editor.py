"""Local wave designer for the pve/arena1 branch. No writes to src."""
import io
import json
import re
import webbrowser
import zipfile
from pathlib import Path
from http.server import BaseHTTPRequestHandler, HTTPServer
from nbt_tool import read_nbt

ROOT = Path(__file__).resolve().parents[1]
PVE = ROOT / "src/data/kitpvp/functions/pve"


def read(name):
    return (PVE / (name + ".mcfunction")).read_text(encoding="utf8")


def catalog():
    mobs = {}
    names = "僵尸 骷髅 板砖哥 大炸弹 斧头哥 发射器 可疑草丛 起义领袖·小 首领·起义领袖".split()
    for i, key in re.findall(r"matches (\d+) run function kitpvp:pve/mob/(\w+)", read("mob_dispatch")):
        mobs[key] = [names[int(i)-1], read("mob/"+key).splitlines()[0].lstrip("# ")]
    guide = (ROOT / "ai-content/arena1-wave-guide.md").read_text(encoding="utf8")
    for i, name, key, desc, note in re.findall(r"\|(\d+)\|\[(.*?)\]\(.*?/summon/(\w+).mcfunction\)\|([^|]+)\|([^|]+)\|", guide):
        mobs[key] = [f"{i} · {name}", desc+"。"+note]
    assert len(mobs) == 44
    return mobs


MOBS = catalog()
_, root = read_nbt(ROOT / "map_sources/trial_arena1-0c3011d3.nbt")
palette = [a["Name"][1].split(":")[-1] for a in root["palette"][1].items]
blocks = {tuple(a["pos"][1].items): palette[a["state"][1]] for a in root["blocks"][1].items}
cells = {}
for z in range(18):
    for x in range(24):
        floor = blocks.get((x, 2, z), "air")
        clear = all(blocks.get((x, y, z), "air") in ("air", "light") for y in (3, 4, 5))
        cells[f"{x+992},{z+992}"] = [floor, clear and 2 <= x <= 16 and 1 <= z <= 15
                                    and floor != "air" and not (6 <= x <= 10 and 6 <= z <= 10)]


def original():
    points = re.findall(r"positioned (\d+) 50 (\d+)", read("spawn_one"))
    waves = []
    for i in range(1, 9):
        body = read(f"wave/{i}")
        title = re.search(r'第 \d+ 波：(.*?)"', body)[1]
        groups = []
        j = 0
        for line in body.splitlines():
            if line.startswith("scoreboard players set #pve_type"):
                key = list(MOBS)[int(line.split()[-1])-1]
            if line == "function kitpvp:pve/spawn_one":
                pos = ",".join(points[j % len(points)])
                if pos == "1006,995":  # Cobblestone wall at foot level.
                    pos = "1005,995"
                groups.append(dict(pos=pos, mob=key, count=1, delay=0, gap=0, target=False))
                j += 1
        waves.append(dict(name=title, groups=groups, rule="clear", value=0, rest=300, warn=0))
    return waves


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


def validate(waves, draft=False):
    check(type(waves) is list and 1 <= len(waves) <= 64, "需要 1–64 波")
    for i, w in enumerate(waves, 1):
        def number(n, low=0, high=72000):
            check(type(n) is int and low <= n <= high, f"第 {i} 波需要 {low}–{high} 的整数")
        check(type(w["name"]) is str and len(w["name"]) <= 40 and (draft or w["name"].strip()), f"检查第 {i} 波名称")
        check(w["rule"] in ("clear", "time", "left", "target"), "未知条件")
        number(w["rest"])
        number(w["warn"], 0, 600)
        number(w["value"], int(not draft and w["rule"] == "time"))
        groups = w["groups"]
        check(type(groups) is list and int(not draft) <= len(groups) <= 128, f"第 {i} 波需要 1–128 组")
        last = total = 0
        for g in groups:
            check(g["mob"] in MOBS and cells[g["pos"]][1] and type(g["target"]) is bool, f"第 {i} 波点位或生灵无效")
            number(g["count"], 1, 64)
            number(g["delay"])
            number(g["gap"])
            total += g["count"]
            last = max(last, g["delay"] + g["gap"]*(g["count"]-1))
        if draft:
            continue
        check(total <= 256, f"第 {i} 波超过 256 只")
        check(w["rule"] != "time" or w["value"] > last, f"第 {i} 波计时须晚于最后一次出怪")
        check(w["rule"] != "target" or any(g["target"] for g in groups), f"请标记第 {i} 波的目标组")


def compile_pack(waves):
    validate(waves)
    n = len(waves)
    files = {}
    def put(path, lines):
        files[f"data/kitpvp/functions/pve/{path}.mcfunction"] = "\n".join(lines)+"\n"

    start = ["scoreboard players add #pve_wave kitpvp.game 1", "scoreboard players set #pve kitpvp.game 1",
             "scoreboard players set #elapsed kitpvp.game 0", "tag @e[tag=kitpvp.wave_goal] remove kitpvp.wave_goal"]
    dispatch = []
    for i, w in enumerate(waves, 1):
        match = f"execute if score #pve_wave kitpvp.game matches {i} run "
        text = json.dumps({"text":f"第 {i} 波 · "+w["name"], "color":"gold"}, ensure_ascii=False)
        start.append(match+"tellraw @a[tag=kitpvp.in_pve] "+text)
        dispatch.append(match+f"function kitpvp:pve/script/{i}")
        events = []
        last = 0
        for g in w["groups"]:
            x,z = map(int, g["pos"].split(","))
            key = g["mob"]
            spot = f"positioned {x+.5} 50 {z+.5}"
            fn = ("summon/" if key.startswith("earth_") else "pve/mob/")+key
            path = "unit/"+key+("_goal" if g["target"] else "")
            # Snapshot only the spawn cell. Existing units must not acquire the new goal.
            near = "@e[type=!minecraft:player,distance=..2]"
            fresh = "@e[type=!minecraft:player,distance=..2,tag=!kitpvp.was_here]"
            unit = [f"tag {near} add kitpvp.was_here", "function kitpvp:"+fn,
                    f"tag {fresh} add kitpvp.wave_unit",
                    f"tag {fresh} remove kitpvp.earth_minion_new",
                    "tag @e[tag=kitpvp.wave_unit,tag=!kitpvp.was_here,distance=..2,tag=kitpvp.earth_minion] add kitpvp.pve_mob"]
            if g["target"]:
                unit.append("tag @e[tag=kitpvp.pve_mob,tag=!kitpvp.was_here,distance=..2] add kitpvp.wave_goal")
            put(path, unit+[f"tag {near} remove kitpvp.was_here"])
            for j in range(g["count"]):
                t = g["delay"]+j*g["gap"]
                last = max(last,t)
                at = "execute if score #elapsed kitpvp.game matches "
                if w["warn"]:
                    events.append(f"{at}{t} {spot} run particle minecraft:flame ~ ~0.2 ~ 0.35 0.1 0.35 0.01 20 force @a[tag=kitpvp.in_pve]")
                events.append(f"{at}{t+w['warn']} {spot} run function kitpvp:pve/{path}")
        events.append("function kitpvp:pve/count")
        ready = f"execute if score #elapsed kitpvp.game matches {last+w['warn']}.. "
        if w["rule"] == "time":
            ready = f"execute if score #elapsed kitpvp.game matches {w['value']+w['warn']}.. "
        elif w["rule"] == "target":
            ready += "unless entity @e[tag=kitpvp.wave_goal] "
        else:
            ready += "if score #pve_left kitpvp.game matches .."+str(w["value"] if w["rule"] == "left" else 0)+" "
        put(f"script/{i}", events+[ready+f"run function kitpvp:pve/finish/{i}"])
        finish = ["function kitpvp:pve/win"] if i == n else [
            "scoreboard players set #pve kitpvp.game 2", f"scoreboard players set #pve_timer kitpvp.game {w['rest']}"]
        if i < n and w["rule"] == "clear":
            finish += ["execute as "+line.split(" as ",1)[1] for line in read("wave_clear").splitlines() if " as @a" in line]
        put(f"finish/{i}", finish)
    put("wave_start", start+["execute as @a[tag=kitpvp.in_pve] at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.5 1.6"])
    put("advance",dispatch+["scoreboard players add #elapsed kitpvp.game 1"])
    tick = read("tick").replace("run function kitpvp:pve/count","run function kitpvp:pve/advance")
    lines = [s for s in tick.splitlines() if "pve/wave_clear" not in s and not s.startswith("#")]
    defeat = next(s for s in lines if "pve/lose" in s)
    put("tick",[defeat]+[s for s in lines if s != defeat])
    put("end",["kill @e[tag=kitpvp.wave_unit,tag=!kitpvp.pve_mob,type=!minecraft:player]"]+read("end").splitlines())
    put("lose", [s for s in read("lose").splitlines() if "subtitle" not in s and "pve/end" not in s]+[
        'title @a[tag=kitpvp.in_pve] subtitle [{"text":"止步第 "},{"score":{"name":"#pve_wave","objective":"kitpvp.game"}},{"text":" 波"}]',
        "function kitpvp:pve/end"])
    put("start_go",read("start_go").replace("pve max 8",f"pve max {n}").splitlines())
    put("win",read("win").replace("八波全清","挑战完成").splitlines())
    hud = [s.replace("/ 8 波",f"/ {n} 波") for s in read("hud").splitlines() if "if score #pve_wave" not in s]
    put("hud",hud+["execute if score #pve kitpvp.game matches 1 store result bossbar kitpvp:pve value run scoreboard players get #pve_wave kitpvp.game"])
    data = io.BytesIO()
    with zipfile.ZipFile(data,"w",zipfile.ZIP_DEFLATED) as archive:
        archive.writestr("pack.mcmeta",json.dumps({"pack":{"pack_format":15,"description":"Arena I / Wave override"}}))
        archive.writestr("waves.json",json.dumps(waves,ensure_ascii=False,indent=2))
        for path, content in files.items():
            archive.writestr(path,content)
    return data.getvalue()


class Editor(BaseHTTPRequestHandler):
    def send(self, content, mime, code=200):
        self.send_response(code)
        self.send_header("Content-Type",mime)
        self.send_header("Content-Length",str(len(content)))
        self.send_header("X-Frame-Options","DENY")
        self.end_headers()
        self.wfile.write(content)

    def do_GET(self):
        if self.path != "/":
            return self.send_error(404)
        page = Path(__file__).with_suffix(".html").read_text(encoding="utf8")
        payload = json.dumps([MOBS,cells,original()],ensure_ascii=False).replace("</","<\\/")
        self.send(page.replace("/*DATA*/",payload).encode(),"text/html;charset=utf-8")

    def do_POST(self):
        if self.headers.get("Origin") != self.server.url or self.path not in ("/validate","/pack"):
            return self.send_error(403)
        try:
            size = int(self.headers["Content-Length"])
            check(0<size<=2000000,"文件过大")
            waves = json.loads(self.rfile.read(size))
            validate(waves, draft=True)
            self.send(compile_pack(waves) if self.path=="/pack" else b"OK","application/octet-stream")
        except (ValueError, TypeError, KeyError, RecursionError) as e:
            self.send(str(e).encode(),"text/plain;charset=utf-8",400)


if __name__ == "__main__":
    with HTTPServer(("127.0.0.1",0),Editor) as server:
        server.url = "http://127.0.0.1:%d"%server.server_port
        print(server.url, flush=True)
        webbrowser.open(server.url)
        server.serve_forever()
