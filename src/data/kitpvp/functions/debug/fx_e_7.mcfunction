# 老虎机·中密度 7/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.59 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.79 0.79 0.79 0.39 35 force
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 1.13 1.13 1.13 0.24 19 force
execute as @p at @s run playsound minecraft:entity.parrot.ambient master @s ~ ~ ~ 0.35 1.12 1
schedule function kitpvp:debug/fx_e_8 1t replace
