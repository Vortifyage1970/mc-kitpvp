# 老虎机·中密度 18/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.33 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.5 1.33 1
execute as @p at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.3 56 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 1.09 1.09 1.09 0.3 58 force
execute as @p at @s run playsound minecraft:entity.panda.ambient master @s ~ ~ ~ 0.35 0.93 1
schedule function kitpvp:debug/fx_e_19 3t replace
