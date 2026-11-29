# 老虎机·中密度 19/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.5 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.81 0.81 0.81 0.3 36 force
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 1.14 1.14 1.14 0.3 50 force
execute as @p at @s run playsound minecraft:entity.panda.ambient master @s ~ ~ ~ 0.75 1.1 1
schedule function kitpvp:debug/fx_e_20 3t replace
