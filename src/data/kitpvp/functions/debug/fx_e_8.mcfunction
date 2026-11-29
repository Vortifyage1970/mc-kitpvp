# 老虎机·中密度 8/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.67 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.45 1.33 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.85 0.85 0.85 0.2 24 force
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 1.03 1.03 1.03 0.18 22 force
execute as @p at @s run playsound minecraft:entity.cat.ambient master @s ~ ~ ~ 0.75 1.05 1
schedule function kitpvp:debug/fx_e_9 1t replace
