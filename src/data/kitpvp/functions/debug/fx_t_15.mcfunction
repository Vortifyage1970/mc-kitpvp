# 十连 A-15/16
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.6 0.89 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.4 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.55 1.78 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.9 0.9 0.9 0.3 30 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.6 0.6 0.6 0.25 12 force
schedule function kitpvp:debug/fx_t_16 3t replace
