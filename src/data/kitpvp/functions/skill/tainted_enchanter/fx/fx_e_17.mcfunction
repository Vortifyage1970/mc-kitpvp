# 老虎机·中密度 17/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.19 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.19 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.38 20 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:end_rod ~ ~1 ~ 1.17 1.17 1.17 0.43 19 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.goat.ambient master @s ~ ~ ~ 0.75 0.95 1
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_18 3t replace
