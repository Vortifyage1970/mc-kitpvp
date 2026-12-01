# 老虎机·中密度 12/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.19 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.19 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 1.13 1.13 1.13 0.38 16 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 1.09 1.09 1.09 0.27 13 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_13 2t replace
