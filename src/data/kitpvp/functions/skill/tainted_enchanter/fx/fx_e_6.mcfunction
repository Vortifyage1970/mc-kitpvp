# 老虎机·中密度 6/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.79 0.79 0.79 0.29 22 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 1.19 1.19 1.19 0.32 18 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_7 1t replace
