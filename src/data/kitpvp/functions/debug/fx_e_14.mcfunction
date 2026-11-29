# 老虎机·中密度 14/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 1.5 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.45 1.5 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.94 0.94 0.94 0.32 33 force
execute as @p at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.25 39 force
execute as @p at @s run playsound minecraft:entity.fox.screech master @s ~ ~ ~ 0.75 1.1 1
schedule function kitpvp:debug/fx_e_15 2t replace
