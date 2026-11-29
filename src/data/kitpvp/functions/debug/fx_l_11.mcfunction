# FX_L 11/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.5 0.5 0.5 0.2 14 force
schedule function kitpvp:debug/fx_l_12 1t replace
