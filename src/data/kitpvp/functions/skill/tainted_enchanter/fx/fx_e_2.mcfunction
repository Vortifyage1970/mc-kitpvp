# 老虎机·中密度 2/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.59 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.19 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 1.12 1.12 1.12 0.35 20 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:end_rod ~ ~1 ~ 1.13 1.13 1.13 0.32 14 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.chicken.ambient master @s ~ ~ ~ 0.75 1.15 1
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_3 1t replace
