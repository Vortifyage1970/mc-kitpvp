"""Check team routing. With --write, regenerate the two dispatch tables."""
import argparse
from pathlib import Path

UTIL = Path(__file__).resolve().parents[1] / "src/data/kitpvp/functions/util"
# Team numbers are persisted in #steam. Append families to preserve existing IDs.
FAMILIES = ("ghost", "turret", "ttamer", "earth", "bomb", "farmer", "trap")


def render():
    index = ["scoreboard players set #steam kitpvp.game 0"]
    join = []
    for family in FAMILIES:
        for slot in range(1, 7):
            team = f"{family}_{slot}"
            number = len(index)
            index.append(f"execute if entity @s[team={team}] run scoreboard players set #steam kitpvp.game {number}")
            join.append(f"execute if score #steam kitpvp.game matches {number} run team join {team} @e[tag=kitpvp.team_new]")
    join.append("tag @e[tag=kitpvp.team_new] remove kitpvp.team_new")
    return {"team_index": index, "team_join": join}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    stale = []
    for name, commands in render().items():
        path = UTIL / (name + ".mcfunction")
        original = path.read_text("utf8") if path.exists() else ""
        header = []
        for line in original.splitlines():
            if not line.startswith("#"):
                break
            header.append(line)
        content = "\n".join(header + commands) + "\n"
        if content != original:
            if args.write:
                path.write_text(content, encoding="utf8")
            else:
                stale.append(name)
    if stale:
        raise SystemExit("Stale team mappings: " + ", ".join(stale))
    print(f"{len(FAMILIES) * 6} team slots verified")


if __name__ == "__main__":
    main()
