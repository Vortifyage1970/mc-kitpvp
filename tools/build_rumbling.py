"""Convert the SiM NBS export to the standalone 1.20.1 rumbling pack."""
from pathlib import Path
import argparse
import json
import re
import tempfile
import zipfile

import gen_rumbling_lyrics as lyrics

ROOT = Path(__file__).resolve().parents[1]
SOURCE = "the_rumbling_attack_on_titan_op7__sim"
BASE = "data/kitpvp/functions/music/"


def build(src, dest, speed):
    files = {}
    for path in src.rglob("*"):
        if not path.is_file() or path.suffix not in (".mcfunction", ".json"):
            continue
        name = path.relative_to(src).as_posix().replace(SOURCE, "rumbling")
        text = path.read_text("utf-8-sig").replace(SOURCE, "rumbling")
        files[name] = text
    music = BASE + "rumbling/"
    assert "speed nbs_TheRumblin 40" in files[music + "load.mcfunction"]
    assert "63040.." in files[music + "tree/788_789.mcfunction"]
    files["pack.mcmeta"] = json.dumps({"pack": {"pack_format": 15, "description": "SiM - The Rumbling (KitPvP)"}})
    files[music + "play.mcfunction"] = "function kitpvp:music/rumbling/stop\n" + files[music + "play.mcfunction"]
    # Keep the game timer fixed. 35 gives 1802 ticks, 40 is the NBS source.
    length = 63040 / (20 * speed)
    seek = 63040 - 400 * speed
    snapshot = (seek - 1) // 80
    load = music + "load.mcfunction"
    files[load] = files[load].replace("speed nbs_TheRumblin 40", f"speed nbs_TheRumblin {speed}")
    original = lyrics.LINES
    with tempfile.TemporaryDirectory() as tmp:
        lyrics.ROOT = tmp
        lyrics.LINES = [(sec * length / 90.18, line) for sec, line in lyrics.LINES]
        scaled = lyrics.LINES
        try:
            lyrics.main()
        finally:
            lyrics.LINES = original
        for path in Path(tmp).glob("*.mcfunction"):
            files[BASE + "rumbling_lyric/" + path.name] = path.read_text("utf8")
    stop = "function kitpvp:music/rumbling_lyric/stop\n"
    start = BASE + "rumbling_lyric/start.mcfunction"
    files[start] = stop + files[start]
    # Skip notes before the last 400 server ticks.
    first, sec = next((i, t) for i, (t, _) in enumerate(scaled) if t >= length - 20 - 0.25)
    files[music + "tail.mcfunction"] = (
        stop + f"scoreboard players set @a[tag=nbs_TheRumblin] nbs_TheRumblin {seek}\n"
        f"scoreboard players set @a[tag=nbs_TheRumblin] nbs_TheRumblin_t {snapshot}\n"
        f"schedule function kitpvp:music/rumbling_lyric/ev_{first:03d} {max(1, round((sec-length+20)*20))}t replace\n"
    )
    for name, text in files.items():
        if name.endswith(".json"):
            json.loads(text)
        for ref in re.findall(r"kitpvp:music/([a-z0-9_/]+)", text):
            assert BASE + ref + ".mcfunction" in files, (name, ref)
    dest.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(dest, "w", zipfile.ZIP_DEFLATED) as out:
        for name, text in sorted(files.items()):
            out.writestr(name, text)
    print(dest, len(files))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("export", type=Path)
    src = parser.parse_args().export
    build(src, ROOT / "out/rumbling.zip", 35)
    build(src, ROOT / "out/rumbling-original.zip", 40)
