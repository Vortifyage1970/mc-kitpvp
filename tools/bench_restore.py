"""Exercise map restores on a disposable 1.20.1 server, never an existing world."""
from __future__ import annotations

import argparse
import re
import secrets
import shutil
import socket
import subprocess
import tempfile
import time
from pathlib import Path

import map_registry
import rcon
import smoke


def sample(java, pid):
    jcmd = java.with_name("jcmd" + java.suffix)
    def inspect(cmd):
        return subprocess.check_output([jcmd, str(pid), cmd], timeout=30).decode(errors="replace")
    inspect("GC.run")
    info = inspect("GC.heap_info")
    used = re.search(r"heap.*used (\d+)K", info)
    if not used:
        raise RuntimeError(info)
    print(f"post-GC {int(used[1])/1024:.1f} MiB", flush=True)


def check_cleanup(run):
    # Two distinct usage counts catch accidental cross-entity scoreboard copies.
    def expect(actor, objective, value):
        result = run(f"execute if score {actor} kitpvp.{objective} matches {value}")
        if "passed" not in result.lower():
            raise RuntimeError(f"{actor}: {objective} expected {value}, got {result}")

    for value in (3, 17):
        run(f'summon armor_stand 0 80 0 {{Tags:["cleanup","case{value}"],NoGravity:1b}}')
        actor = f"@e[tag=case{value},limit=1]"
        run(f"scoreboard players set {actor} kitpvp.chaos_skill_used {value}")
        run(f"scoreboard players set {actor} kitpvp.trap_jump_used {value}")
    run("execute as @e[tag=cleanup] run function kitpvp:util/clear_player")
    for value in (3, 17):
        actor = f"@e[tag=case{value},limit=1]"
        expect(actor, "chaos_skill_last", value)
        expect(actor, "trap_float_last", value)
        for slot in ("burger_slot", "ench_slot", "bk_slot"):
            run(f"scoreboard players set {actor} kitpvp.{slot} 5")
        run(f"scoreboard players set {actor} kitpvp.kit 89")
        run(f"execute as {actor} run function kitpvp:player/eliminate")
        for slot in ("burger_slot", "ench_slot", "bk_slot"):
            expect(actor, slot, 0)
        expect(actor, "kit", 89)
        expect(actor, "alive", 0)
    run("kill @e[tag=cleanup]")
    print("Per-entity snapshot and HUD cleanup checks passed")


def check_tick_dispatch(run):
    # Empty server: existing entities must keep ticking even without their caster.
    probe = "@e[tag=bench_tick,limit=1]"
    run('summon marker 0 90 0 {Tags:["bench_tick","kitpvp.earth_minion","kitpvp.earth_dominion"]}')
    run("function kitpvp:tick/kits_d")
    if "passed" not in run(f"execute if score {probe} kitpvp.dominion_age matches 1..").lower():
        raise RuntimeError("ownerless Earth entity stopped ticking")
    run(f"kill {probe}")
    run('summon marker 0 90 0 {Tags:["bench_portal"]}')
    portal = "@e[tag=bench_portal,limit=1]"
    run(f"scoreboard players set {portal} kitpvp.tep_life 400")
    run(f"tag {portal} add kitpvp.tep_portal")
    run("function kitpvp:tick/kits_e")
    if "passed" not in run(f"execute if score {portal} kitpvp.tep_life matches 1..399").lower():
        raise RuntimeError("ownerless portal stopped ticking")
    run(f"kill {portal}")
    print("Ownerless tick checks passed")


def check_pet_owners(run):
    for kit, owner, pet, field in (("venus", "vtid", "venus_dog", "dog_owner"),
                                   ("pluto", "ptid", "pluto_parrot", "parrot_owner")):
        actors = ["@e[tag=pet_case_a,limit=1]", "@e[tag=pet_case_b,limit=1]"]
        for name in ("a", "b"):
            run(f'summon armor_stand 0 80 0 {{Tags:["pet_case_{name}"],NoGravity:1b}}')

        def call(actor, action):
            result = run(f"execute as {actor} at @s run function kitpvp:{action}")
            if "Executed" not in result:
                raise RuntimeError(result)

        def select(actor):
            call(actor, "kit/" + kit)
            if kit == "pluto":
                call(actor, "skill/pluto/spawn")

        first, second = actors
        select(first)
        select(second)
        call(first, "skill/venus/dog_alive_check" if kit == "venus" else "skill/pluto/check")
        select(first)
        # Looking up A must not rewind issuance to B's current number.
        if "passed" not in run(f"execute if score {first} kitpvp.{owner} > {second} kitpvp.{owner}").lower():
            raise RuntimeError(f"{kit}: owner number reused")
        call(first, "player/eliminate")
        time.sleep(1.5)
        for actor, expected in ((first, 0), (second, 1)):
            run("scoreboard players set #probe kitpvp.game 0")
            run(f"execute as @e[tag=kitpvp.{pet}] if score @s kitpvp.{field} = {actor} kitpvp.{owner} run scoreboard players add #probe kitpvp.game 1")
            if "passed" not in run(f"execute if score #probe kitpvp.game matches {expected}").lower():
                raise RuntimeError(f"{kit}: wrong pet count for {actor}")
        call(second, "util/clear_player")
        for actor in actors:
            run(f"kill {actor}")
        time.sleep(1.5)
    print("Venus and Pluto owner isolation passed")


def check_shared_cooldown(run):
    run('summon marker 0 90 0 {Tags:["bench_cooldown"]}')
    actor = "@e[tag=bench_cooldown,limit=1]"
    for cd, cd2, expected in ((0, 0, 0), (1, 0, 1), (0, 21, 2), (900, 900, 45), (4800, 4800, 240)):
        run(f"scoreboard players set {actor} kitpvp.cd {cd}")
        run(f"scoreboard players set {actor} kitpvp.cd2 {cd2}")
        run(f"execute as {actor} run function kitpvp:skill/tainted_fisher/check_cast")
        if "passed" not in run(f"execute if score {actor} kitpvp.tmp matches {expected}").lower():
            raise RuntimeError(f"shared cooldown {cd}/{cd2}: expected {expected}")
    run(f"tag {actor} add kitpvp.tainted_fisher_cang")
    run(f"execute as {actor} run function kitpvp:skill/tainted_fisher/check_cast")
    if "passed" not in run(f"execute if score {actor} kitpvp.tmp matches -1").lower():
        raise RuntimeError("windup mistaken for cooldown")
    # Same tick as life decrementing both cooldowns to zero.
    for key in ("cd", "cd2"):
        run(f"scoreboard players set {actor} kitpvp.{key} 0")
    run(f"scoreboard players set {actor} kitpvp.tainted_fisher_domain_timer 1201")
    run(f"execute as {actor} at @s run function kitpvp:skill/tainted_fisher/domain_tick")
    for key in ("cd", "cd2"):
        if "passed" not in run(f"execute if score {actor} kitpvp.{key} matches 4800").lower():
            raise RuntimeError("domain windup exposed a zero-cooldown tick")
    run(f"kill {actor}")
    print("Shared cooldown checks passed")


def check_core(run):
    kits = smoke.kits()
    if not kits:
        raise RuntimeError("no kits found")
    for kid, name in kits:
        # 唯一标签避免上一轮尚在死亡动画里的靶被重复选中。
        tag = f"bench_dummy_{kid}"
        run(f'summon minecraft:armor_stand 0 80 0 {{Tags:["{tag}"],NoGravity:1b,Invulnerable:1b}}')
        actor = f"@e[tag={tag},limit=1]"
        reply = run(f"execute as {actor} at @s run function kitpvp:kit/{name}")
        result = run(f"execute if score {actor} kitpvp.kit matches {kid}")
        if "Executed" not in reply or "passed" not in result.lower():
            raise RuntimeError(f"{name}: {reply}, {result}, {run(f'scoreboard players get {actor} kitpvp.kit')}")
        run(f"kill {actor}")
    print(f"{len(kits)} kit IDs verified")
    run("scoreboard players set #cart_cd1 kitpvp.game 9")
    run("function kitpvp:tick/world")
    if "passed" not in run("execute if score #cart_cd1 kitpvp.game matches 9").lower():
        raise RuntimeError("cart cooldown advanced in lobby")
    run("function kitpvp:map/toronto/cart_tick")
    if "passed" not in run("execute if score #cart_cd1 kitpvp.game matches 8").lower():
        raise RuntimeError("cart cooldown did not advance")
    run("function kitpvp:map/toronto/cart_reset")
    if "passed" not in run("execute if score #cart_cd1 kitpvp.game matches 0").lower():
        raise RuntimeError("cart cooldown did not reset")
    print("Toronto cooldown checks passed")


def check_legacy(run):
    def actor(tag, kit):
        run(f'summon armor_stand 0 80 0 {{Tags:["{tag}"],NoGravity:1b}}')
        target = f"@e[tag={tag},limit=1]"
        run(f"execute as {target} at @s run function kitpvp:kit/{kit}")
        return target

    def expect(target, key, value):
        if "passed" not in run(f"execute if score {target} kitpvp.{key} matches {value}").lower():
            raise RuntimeError(run(f"scoreboard players get {target} kitpvp.{key}"))

    a = actor("bench_a", "charger")
    b = actor("bench_b", "charger")
    run(f"execute as {a} at @s run function kitpvp:skill/charger/cow")
    for _ in range(3):
        for target in (a, b):
            run(f"execute as {target} at @s run function kitpvp:skill/charger/tick")
    expect(a, "momentum", 1)
    expect(b, "momentum", 0)
    run("kill @e[tag=kitpvp.charge_cow]")
    f = actor("bench_f", "fighter")
    run(f"scoreboard players set {f} kitpvp.growth 4")
    run(f"scoreboard players set {f} kitpvp.fistBank 1")
    run(f"execute as {f} run function kitpvp:skill/fighter/spend")
    expect(f, "growth", 5)
    for i in range(4):
        run(f"execute as {f} run function kitpvp:skill/fighter/hit")
        expect(f, "empowered", int(i == 3))
    o = actor("bench_o", "otto")
    run(f"scoreboard players set {o} kitpvp.momentum 399")
    run(f"execute as {o} run function kitpvp:skill/otto/charge")
    expect(o, "momentum", 400)
    run(f"execute as {o} run function kitpvp:skill/otto/release")
    expect(o, "momentum", 0)
    p = actor("bench_p", "puppeteer")
    run(f"execute as {p} at @s run function kitpvp:bench_puppet")
    expect("#twins", "game", 2)
    expect("#saved", "game", 3)
    expect(p, "lives", 2)
    expect(p, "deaths", 1)
    expect(p, "waitSoul", 0)
    print("Puppet twins, boosted health, revival and failure passed")
    for target in (a, b, f, o, p):
        run(f"kill {target}")
    print("Cow ownership, fighter growth and otto release passed")


def check_round(run):
    def expect(state):
        if "passed" not in run(f"execute if score #state kitpvp.game matches {state}").lower():
            raise RuntimeError(f"expected round state {state}")

    run("function kitpvp:game/end")
    expect(0)
    run("scoreboard players set #global kitpvp.map 0")
    run("scoreboard players set #state kitpvp.game 1")
    run("function kitpvp:game/end")
    expect(2)
    run("function kitpvp:debug/force_reset")
    expect(0)
    run("scoreboard players set #state kitpvp.game 1")
    run("function kitpvp:game/finish_reset")
    expect(1)
    run("function kitpvp:game/end")
    expect(2)
    for _ in range(50):
        time.sleep(.5)
        if "passed" in run("execute if score #state kitpvp.game matches 0").lower():
            break
    expect(0)
    print("Round transition checks passed")


def check_drop_window(run, spot):
    # Inject after the 2-tick pass. Starting another round must close the window.
    def drop():
        result = run(f'summon item {spot} {{Tags:["bench_drop"],Item:{{id:"minecraft:diamond",Count:1b}}}}')
        if "Summoned" not in result:
            raise RuntimeError(result)

    def expect(present):
        reply = run("execute if entity @e[tag=bench_drop]")
        if ("passed" in reply.lower()) != present:
            raise RuntimeError(f"map cleanup expected present={present}: {reply}")

    time.sleep(.35)
    drop()
    expect(True)
    time.sleep(1.5)
    expect(False)
    drop()
    run("function kitpvp:game/cancel_pending")
    run("scoreboard players set #state kitpvp.game 1")
    run("function kitpvp:map/prepare_round")
    expect(False)
    drop()
    run("function kitpvp:map/finish_restore")
    expect(True)
    run("kill @e[tag=bench_drop]")
    run("scoreboard players set #state kitpvp.game 0")
    print("Late drops, next-round cleanup and active-round protection passed")


def benchmark(run, sample_heap):
    run("gamerule doMobSpawning false")
    run("gamerule randomTickSpeed 0")
    sample_heap()
    active = map_registry.pool(map_registry.read())
    for row in sorted(active, key=lambda r: r["key"] != "mansion"):
        mid, name = int(row["id"]), row["key"]
        body=(smoke.SRC/"data/kitpvp/functions/map"/name/"restore.mcfunction").read_text("utf8")
        parts=re.findall(r"^place template kitpvp:\w+ (-?\d+) (-?\d+) (-?\d+)",body,re.M)
        xs,ys,zs=zip(*[tuple(map(int,p)) for p in parts])
        x,z=min(xs),min(zs)
        x2,z2=max(xs)+48,max(zs)+48
        print(name,run(f"forceload add {x} {z} {x2} {z2}"),flush=True)
        for _ in range(150):
            if "passed" in run(f"execute if loaded {x} 70 {z} if loaded {x2} 70 {z2} if loaded {x} 70 {z2} if loaded {x2} 70 {z}").lower():
                break
            time.sleep(.2)
        else:
            raise RuntimeError("chunks not ready")
        time.sleep(1)
        if name == "mansion":
            pos = f"{x+8} 130 {z+8}"
            run("summon minecraft:cow " + pos + " {NoAI:1b,NoGravity:1b,UUID:[I;1,2,3,4]}")
            probe = "data get entity 00000001-0000-0002-0000-000300000004 DeathTime"
            print("before death", run(probe))
            run("kill @e[type=cow]")
            print("during death", run(probe))
            time.sleep(1.7)
            print("after death", run(probe))
        run(f"scoreboard players set #global kitpvp.map {mid}")
        for trial in range(3 if name in ('earth','mansion','desert','mineshaft') else 1):
            if trial==2 and name in ("mansion", "earth"):
                run(f"setblock {x+8} {max(ys)+44} {z+8} minecraft:chest")
                reply = run(f"item replace block {x+8} {max(ys)+44} {z+8} container.0 with minecraft:diamond 13")
                if "Replaced" not in reply:
                    raise RuntimeError(reply)
            spot = f"{x+8} 135 {z+8}"
            for mob, nbt in (("experience_orb", "Value:1"), ("marker", 'Tags:["kitpvp.spawn_anchor"]'),
                             ("cow", 'NoAI:1b,Tags:["kitpvp.earth_minion"]')):
                result = run(f"summon minecraft:{mob} {spot} {{{nbt}}}")
                if "Summoned" not in result:
                    raise RuntimeError(result)
            t=time.monotonic()
            print(run("function kitpvp:game/reset"),round(time.monotonic()-t,2),flush=True)
            if name == "mansion" and trial == 1:
                check_drop_window(run, spot)
            if name in ("mansion", "desert", "mineshaft"):
                # Hanging entities validate support and overlaps after ~100 ticks.
                target = int(run("time query gametime").split()[-1]) + 120
                for _ in range(60):
                    time.sleep(.5)
                    if int(run("time query gametime").split()[-1]) >= target:
                        break
                else:
                    raise RuntimeError("decor check timed out")
            else:
                time.sleep(1.5)
            if "passed" in run('execute if entity @e[type=item,nbt={Item:{id:"minecraft:diamond"}}]').lower():
                raise RuntimeError(f"{name}: leftover diamond")
            if trial == 2 and name in ("mansion", "earth") and "passed" in run(f"execute if block {x+8} {max(ys)+44} {z+8} minecraft:chest").lower():
                raise RuntimeError(f"{name}: temporary container not restored")
            pos={"mansion":"6661 77 -10","earth":"-687 95 -677"}.get(name)
            if pos:
                stock = run("data get block "+pos+" Items[0].id")
                print("stock", stock, flush=True)
                expected = "dried_kelp" if name == "mansion" else "ender_eye"
                if expected not in stock:
                    raise RuntimeError(stock)
            for selector in ("type=experience_orb", "tag=kitpvp.spawn_anchor", "tag=kitpvp.earth_minion"):
                if "passed" in run(f"execute positioned {spot} if entity @e[{selector},distance=..64]").lower():
                    raise RuntimeError(f"{name}: residual {selector}")
            if name in ("mansion", "desert", "mineshaft"):
                for kind in ("painting", "item_frame", "glow_item_frame"):
                    box = f"x={x-2},y=-64,z={z-2},dx={x2-x+3},dy=383,dz={z2-z+3}"
                    drops = run(f'execute if entity @e[type=item,{box},nbt={{Item:{{id:"minecraft:{kind}"}}}}]')
                    if drops != "Test failed":
                        raise RuntimeError(f"{name}: dropped {kind}: {drops}")
                    reply = run(f"execute if entity @e[type=minecraft:{kind},{box}]")
                    expected = {"mansion": {"painting": 38, "item_frame": 1},
                                "desert": {"item_frame": 26, "glow_item_frame": 6},
                                "mineshaft": {"item_frame": 1, "painting": 1}}[name].get(kind, 0)
                    count = re.search(r"count: (\d+)", reply)
                    actual = int(count[1]) if count else (0 if reply == "Test failed" else -1)
                    if actual != expected:
                        raise RuntimeError(f"{name} {kind}: expected {expected}, got {reply}")
                print(name, trial, "decor verified")
            sample_heap()
        run(f"forceload remove {x} {z} {x2} {z2}")
    time.sleep(6)
    sample_heap()
    print(run("reload"),flush=True)
    time.sleep(6)
    sample_heap()


def earth_pack():
    import arena_editor as editor
    import zipfile
    import io
    waves = editor.original()
    mobs = list(editor.MOBS)
    assert len(mobs) == 64
    waves[0]["groups"] = [dict(waves[0]["groups"][0], mob=k) for k in mobs]
    waves[1]["groups"][0].update(mob="earth_grass", target=True)
    buf = io.BytesIO(editor.compile_pack(waves))
    with zipfile.ZipFile(buf, "a") as archive:
        lines = ["scoreboard players set #passed kitpvp.game 0",
                 "scoreboard players set #leaks kitpvp.game 0"]
        for i, key in enumerate(mobs):
            count = 3 if key == "earth_leaker" else 1
            lines += [
                f"execute positioned 1000 50 1000 run function kitpvp:pve/unit/{key}",
                "function kitpvp:pve/count",
                f"execute if score #pve_left kitpvp.game matches {count} run scoreboard players add #passed kitpvp.game 1",
                f"execute unless score #pve_left kitpvp.game matches {count} run scoreboard players set #missing kitpvp.game {i}",
                "function kitpvp:pve/end",
                "execute if entity @e[tag=kitpvp.wave_unit] run scoreboard players add #leaks kitpvp.game 1",
                "execute if entity @e[tag=kitpvp.earth_minion] run scoreboard players add #leaks kitpvp.game 1",
                "execute if entity @e[tag=kitpvp.pve_mob] run scoreboard players add #leaks kitpvp.game 1",
                "execute if entity @e[tag=kitpvp.arena_timed] run scoreboard players add #leaks kitpvp.game 1",
            ]
        archive.writestr("data/kitpvp/functions/earth_test.mcfunction", "\n".join(lines))
    return buf.getvalue()


def check_earth(run):
    def expect(holder, value):
        if "passed" not in run(f"execute if score {holder} kitpvp.game matches {value}").lower():
            raise RuntimeError(run(f"scoreboard players get {holder} kitpvp.game"),
                               run("scoreboard players get #missing kitpvp.game"))

    run("forceload add 992 992 1008 1008")
    run("time set midnight")
    run("fill 992 49 992 1008 49 1008 stone")
    run("function kitpvp:earth_test")
    expect("#passed", 64)
    expect("#leaks", 0)
    print("64 arena spawns passed")
    for leader in ("leader_small", "boss"):
        run(f"execute positioned 1000 50 1000 run function kitpvp:pve/unit/{leader}")
        run("scoreboard players set @e[tag=kitpvp.arena_leader] kitpvp.game 1")
        run("function kitpvp:pve/reinforce")
        run("function kitpvp:pve/count")
        expect("#pve_left", 2)
        run("scoreboard players set #arena_wood kitpvp.game 1")
        run("function kitpvp:pve/reinforce")
        run("function kitpvp:pve/count")
        expect("#pve_left", 3)
        for tag in ("tf_leader", "tf_stone", "tf_wood", "team_new"):
            if "passed" in run(f"execute if entity @e[tag=kitpvp.{tag}]").lower():
                raise RuntimeError("PvP tag leaked: "+tag)
        run("function kitpvp:pve/end")
    for mob in ("burger_beast", "bomber_track"):
        run(f"execute positioned 1000 50 1000 run function kitpvp:pve/unit/{mob}")
        run("scoreboard players set @e[tag=kitpvp.arena_timed] kitpvp.game 1")
        run("function kitpvp:pve/timed")
        run("function kitpvp:pve/count")
        expect("#pve_left", int(mob == "bomber_track"))
        run("function kitpvp:pve/end")
    print("Both leaders, farmer waves and timed units passed")
    run("execute positioned 1000 50 1000 run function kitpvp:pve/unit/earth_grass_goal")
    check = "execute at @e[tag=kitpvp.wave_goal,limit=1] run function kitpvp:pve/earth/probe"
    run(check)
    run("execute store result score #goals kitpvp.game if entity @e[tag=kitpvp.wave_goal]")
    expect("#goals", 1)
    run("scoreboard players set @e[tag=kitpvp.wave_goal] kitpvp.earth_grass_arm 0")
    run(check)
    run("function kitpvp:pve/count")
    expect("#pve_left", 2)
    run("execute store result score #goals kitpvp.game if entity @e[tag=kitpvp.wave_goal]")
    expect("#goals", 0)
    run("function kitpvp:pve/end")
    for mode, expected in [("pve/mob/grass", 2), ("summon/earth_grass", 0)]:
        run(f"execute positioned 1000 50 1000 run function kitpvp:{mode}")
        run("damage @e[tag=kitpvp.earth_grass,limit=1] 3")
        time.sleep(.5)
        run("function kitpvp:pve/count")
        expect("#pve_left", expected)
        run("execute store result score #kids kitpvp.game if entity @e[type=zombie,nbt={IsBaby:1b},tag=kitpvp.earth_minion]")
        expect("#kids", 2)
        run("function kitpvp:pve/end")
        run("kill @e[tag=kitpvp.earth_minion]")
    run("execute positioned 1000 50 1000 run function kitpvp:pve/unit/earth_ilsacul")
    run("scoreboard players set #arena_pig kitpvp.game 59")
    run("function kitpvp:pve/earth/tick")
    run("function kitpvp:pve/count")
    expect("#pve_left", 2)
    run("function kitpvp:pve/end")
    print("Grass split, PvP ownership and pig copy passed")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--lowmem", action="store_true")
    parser.add_argument("--core-only", action="store_true")
    parser.add_argument("--earth-only", action="store_true")
    args = parser.parse_args()
    out = smoke.ROOT / "out"
    scratch = out / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    base, java = smoke.SERVER_DIR, smoke.JAVA
    with tempfile.TemporaryDirectory(prefix="kitpvp-bench-", dir=scratch) as tmp:
        d=Path(tmp)
        for file in ("server.jar","eula.txt"):
            shutil.copy2(base/file,d/file)
        if args.lowmem:
            target = d / "world/datapacks"
            target.mkdir(parents=True)
            shutil.copy2(out / "kitpvp-lowmem.zip", target)
        else:
            shutil.copytree(smoke.SRC, d / "world/datapacks/kitpvp")
        # Run the simulated last tick atomically, before orphan cleanup sees the stand.
        fixture = d / "world/datapacks/bench"
        fixture.mkdir()
        (fixture / "pack.mcmeta").write_text('{"pack":{"pack_format":15,"description":"bench"}}')
        functions = fixture / "data/kitpvp/functions"
        functions.mkdir(parents=True)
        (functions / "bench_puppet.mcfunction").write_text("""tag @s add kitpvp.downed
tag @s add kitpvp.double_soul
scoreboard players set @s kitpvp.deaths 0
scoreboard players set @s kitpvp.boost 1
scoreboard players set @s kitpvp.waitSoul 1
function kitpvp:skill/puppeteer/manifest
scoreboard players set #twins kitpvp.game 0
execute as @e[tag=kitpvp.puppet,nbt={Health:40.0f}] run scoreboard players add #twins kitpvp.game 1
function kitpvp:skill/puppeteer/watch
scoreboard players operation #saved kitpvp.game = @s kitpvp.lives
tag @s add kitpvp.downed
scoreboard players set @s kitpvp.waitSoul 1
function kitpvp:skill/puppeteer/watch
""", encoding="utf8")
        if args.earth_only:
            (d/"world/datapacks/waves.zip").write_bytes(earth_pack())
        with socket.socket() as sock:
            sock.bind(("127.0.0.1",0))
            port=sock.getsockname()[1]
        key=secrets.token_hex(18)
        (d/"server.properties").write_text(
            f"server-ip=127.0.0.1\nserver-port=0\nenable-rcon=true\nrcon.port={port}\nrcon.password={key}\n"
            "level-type=minecraft:flat\ngenerate-structures=false\nview-distance=3\nsimulation-distance=3\nspawn-protection=0\n")
        def run(cmd):
            return rcon.run([cmd],host="127.0.0.1",port=port,password=key)[0].split("\n",1)[1].strip()
        with (d/"run.log").open("wb") as log:
            proc=subprocess.Popen([str(java),"-Xms512M","-Xmx2G","-XX:ActiveProcessorCount=2","-jar","server.jar","nogui"],cwd=d,stdout=log,stderr=subprocess.STDOUT)
            try:
                for _ in range(120):
                    if proc.poll() is not None:
                        raise RuntimeError("server terminated")
                    try:
                        if "players" in run("list"):
                            break
                    except OSError:
                        time.sleep(1)
                else:
                    raise RuntimeError("startup timeout")
                if args.earth_only:
                    check_earth(run)
                else:
                    check_tick_dispatch(run)
                    check_cleanup(run)
                    check_pet_owners(run)
                    check_shared_cooldown(run)
                    check_core(run)
                    check_legacy(run)
                    check_round(run)
                if not args.core_only and not args.earth_only:
                    benchmark(run,lambda: sample(java,proc.pid))
                errors = [line for line in (d/"run.log").read_text("utf8", errors="replace").splitlines()
                          if "Failed to load function" in line or "Whilst parsing" in line or "Hanging entity at invalid position" in line]
                if errors:
                    raise RuntimeError(errors[:3])
            except BaseException:
                print((d/"run.log").read_text("utf8", errors="replace")[-5500:])
                raise
            finally:
                if proc.poll() is None:
                    try:
                        run("stop")
                        proc.wait(timeout=40)
                    except (OSError,subprocess.TimeoutExpired):
                        proc.terminate()
                        proc.wait(timeout=15)


if __name__=="__main__":
    main()
