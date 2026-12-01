# 老虎机·中密度 3/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.67 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 0.99 0.99 0.99 0.21 20 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.76 0.76 0.76 0.35 15 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_4 1t replace
