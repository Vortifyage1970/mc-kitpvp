# 老虎机·密 19/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.5 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.55 1.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.5 1.5 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 1.18 1.18 1.18 0.3 55 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.99 0.99 0.99 0.48 44 force
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 1.56 1.56 1.56 0.43 41 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 1.08 1.08 1.08 0.41 47 force
schedule function kitpvp:debug/fx_e_20 3t replace
