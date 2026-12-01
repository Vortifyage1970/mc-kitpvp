# 老虎机·中密度 19/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 0.81 0.81 0.81 0.3 18 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 1.14 1.14 1.14 0.3 25 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.panda.ambient master @s ~ ~ ~ 0.75 1.1 1
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_20 3t replace
