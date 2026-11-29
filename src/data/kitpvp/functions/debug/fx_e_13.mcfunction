# 老虎机·中密度 13/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 1.33 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.87 0.87 0.87 0.26 38 force
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.98 0.98 0.98 0.27 33 force
schedule function kitpvp:debug/fx_e_14 2t replace
