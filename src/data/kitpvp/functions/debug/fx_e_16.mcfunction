# 老虎机·中密度 16/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.0 1
execute as @p at @s run particle minecraft:cherry_leaves ~ ~1 ~ 1.35 1.35 1.35 0.29 41 force
execute as @p at @s run particle minecraft:cherry_leaves ~ ~1 ~ 1.08 1.08 1.08 0.34 36 force
schedule function kitpvp:debug/fx_e_17 3t replace
