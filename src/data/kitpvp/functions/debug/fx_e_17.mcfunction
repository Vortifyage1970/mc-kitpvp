# 老虎机·中密度 17/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.19 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.5 1.19 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.38 39 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 1.17 1.17 1.17 0.43 38 force
execute as @p at @s run playsound minecraft:entity.goat.ambient master @s ~ ~ ~ 0.55 0.95 1
schedule function kitpvp:debug/fx_e_18 3t replace
