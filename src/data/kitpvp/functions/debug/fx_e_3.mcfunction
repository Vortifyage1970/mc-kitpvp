# 老虎机·中密度 3/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.67 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.99 0.99 0.99 0.21 41 force
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.76 0.76 0.76 0.35 30 force
schedule function kitpvp:debug/fx_e_4 1t replace
