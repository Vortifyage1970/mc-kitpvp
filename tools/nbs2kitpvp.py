# -*- coding: utf-8 -*-
"""把 .nbs 直接转成 kitpvp 的 music/<song> 播放器（notes/ + tree/ + play/stop/tick/load）。"""
import argparse, os, sys, json
import pynbs

INSTR = ["harp","bass","basedrum","snare","hat","guitar","flute","bell","chime",
         "xylophone","iron_xylophone","cow_bell","didgeridoo","bit","banjo","pling"]

def pitch_for(key):
    n = key
    p = 2 ** ((n - 66) / 12.0)
    while p < 0.5:
        n += 12; p = 2 ** ((n - 66) / 12.0)
    while p > 2.0:
        n -= 12; p = 2 ** ((n - 66) / 12.0)
    return round(p, 6)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--nbs", required=True)
    ap.add_argument("--song", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--scale", type=int, default=6)
    ap.add_argument("--speed", type=int, default=5)
    a = ap.parse_args()

    s = pynbs.read(a.nbs)
    events = {}
    for n in s.notes:
        unit = n.tick * a.scale
        events.setdefault(unit, []).append(
            (INSTR[n.instrument], round(max(0.1, min(1.0, n.velocity / 100.0)), 3), pitch_for(n.key)))
    for u in events:
        events[u] = sorted(set(events[u]))

    maxtick = max(events) if events else 0
    root = os.path.join(a.out, a.song)
    notes_dir = os.path.join(root, "notes"); tree_dir = os.path.join(root, "tree")
    os.makedirs(notes_dir, exist_ok=True); os.makedirs(tree_dir, exist_ok=True)

    def w(path, text):
        with open(path, "w", encoding="utf-8", newline="\n") as f:
            f.write(text)

    for u, notes in events.items():
        lines = [f"playsound minecraft:block.note_block.{i} master @a[distance=..24] ~ ~1.5 ~ {v} {p}"
                 for i, v, p in notes]
        w(os.path.join(notes_dir, f"{u}.mcfunction"), "\n".join(lines) + "\n")

    ticks = sorted(events)

    def build_node(lo, hi):
        subset = [t for t in ticks if lo <= t <= hi]
        if not subset:
            return None
        name = f"{lo}_{hi}"
        path = os.path.join(tree_dir, name + ".mcfunction")
        if hi - lo <= 96:
            lines = []
            for t in subset:
                lines.append(f"execute as @s[scores={{nbs_{a.song}={t}}}] run function kitpvp:music/{a.song}/notes/{t}")
            w(path, "\n".join(lines) + "\n")
            return name
        mid = (lo + hi) // 2
        left = build_node(lo, mid)
        right = build_node(mid + 1, hi)
        lines = []
        if left:
            lines.append(f"execute as @s[scores={{nbs_{a.song}=..{mid}}}] run function kitpvp:music/{a.song}/tree/{left}")
        if right:
            lines.append(f"execute as @s[scores={{nbs_{a.song}={mid + 1}..}}] run function kitpvp:music/{a.song}/tree/{right}")
        w(path, "\n".join(lines) + "\n")
        return name

    root_name = build_node(0, maxtick)

    obj = f"nbs_{a.song}"
    w(os.path.join(root, "load.mcfunction"),
      f"scoreboard objectives add {obj} dummy\n"
      f"scoreboard players set speed {obj} {a.scale}\n")
    w(os.path.join(root, "play.mcfunction"),
      f"tag @s add {obj}\nscoreboard players set @s {obj} 0\n")
    w(os.path.join(root, "stop.mcfunction"),
      f"tag @s remove {obj}\nscoreboard players reset @s {obj}\n")
    w(os.path.join(root, "pause.mcfunction"), f"tag @s remove {obj}\n")
    w(os.path.join(root, "uninstall.mcfunction"),
      f"tag @e remove {obj}\nscoreboard objectives remove {obj}\n")
    w(os.path.join(root, "tick.mcfunction"),
      f"execute as @e[tag={obj}] run scoreboard players operation @s {obj} += speed {obj}\n"
      f"execute as @e[tag={obj},scores={{{obj}={maxtick + 1}..}}] run function kitpvp:music/{a.song}/stop\n"
      f"execute as @e[tag={obj}] at @s run function kitpvp:music/{a.song}/tree/{root_name}\n"
      f"execute as @e[tag={obj}] at @s run function kitpvp:music/{a.song}/lyrics\n")
    print(json.dumps({"units": len(events), "notes": sum(len(v) for v in events.values()),
                      "last_unit": maxtick, "seconds": round(maxtick / 20 / a.scale * a.scale / 20, 2),
                      "root": root_name}, ensure_ascii=False))

if __name__ == "__main__":
    main()
