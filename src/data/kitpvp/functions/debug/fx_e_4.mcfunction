# 老虎机·中密度 4/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.75 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.45 1.5 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 1.18 1.18 1.18 0.17 37 force
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.8 0.8 0.8 0.2 43 force
schedule function kitpvp:debug/fx_e_5 1t replace
