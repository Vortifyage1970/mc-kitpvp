# 老虎机·中密度 2/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.59 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.45 1.19 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 1.12 1.12 1.12 0.35 39 force
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 1.13 1.13 1.13 0.32 27 force
execute as @p at @s run playsound minecraft:entity.chicken.ambient master @s ~ ~ ~ 0.75 1.15 1
schedule function kitpvp:debug/fx_e_3 1t replace
