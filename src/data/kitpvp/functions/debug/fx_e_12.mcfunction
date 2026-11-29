# 老虎机·中密度 12/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 1.19 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.45 1.19 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 1.13 1.13 1.13 0.38 31 force
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 1.09 1.09 1.09 0.27 26 force
schedule function kitpvp:debug/fx_e_13 2t replace
