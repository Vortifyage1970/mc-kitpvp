# 老虎机·中密度 1/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.95 0.95 0.95 0.16 22 force
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.65 0.65 0.65 0.32 27 force
schedule function kitpvp:debug/fx_e_2 1t replace
