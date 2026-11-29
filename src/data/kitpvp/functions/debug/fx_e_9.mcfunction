# 老虎机·中密度 9/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.75 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.65 0.65 0.65 0.33 25 force
execute as @p at @s run particle minecraft:cherry_leaves ~ ~1 ~ 1.04 1.04 1.04 0.25 20 force
schedule function kitpvp:debug/fx_e_10 1t replace
