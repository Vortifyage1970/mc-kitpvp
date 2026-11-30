# 老虎机·中密度 20/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 0.75 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 1.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 2.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1.0 2.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.8 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:totem_of_undying ~ ~1 ~ 1.0 1.0 1.0 0.8 60 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:firework ~ ~1 ~ 1.6 1.6 1.6 0.3 60 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:flash ~ ~1 ~ 0.1 0.1 0.1 0.1 3 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.1 0.1 0.1 0.1 3 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 1.3 1.3 1.3 0.7 60 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 1.3 1.3 1.3 0.6 50 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.firework_rocket.blast master @s ~ ~ ~ 0.55 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.firework_rocket.large_blast master @s ~ ~ ~ 0.55 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.7 1.0 1
tag @a remove kitpvp.fx_owner
