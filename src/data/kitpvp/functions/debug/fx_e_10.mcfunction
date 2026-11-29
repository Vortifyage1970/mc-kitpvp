# 老虎机 10/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.6 0.89 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1.78 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.8 0.8 0.8 0.3 30 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.5 0.5 0.5 0.25 10 force
schedule function kitpvp:debug/fx_e_11 1t replace
