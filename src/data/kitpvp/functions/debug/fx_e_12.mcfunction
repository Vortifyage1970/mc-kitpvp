# 老虎机 12/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.6 1.19 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1.19 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.8 0.8 0.8 0.3 30 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.5 0.5 0.5 0.25 10 force
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.7 0.7 0.7 0.2 24 force
schedule function kitpvp:debug/fx_e_13 2t replace
