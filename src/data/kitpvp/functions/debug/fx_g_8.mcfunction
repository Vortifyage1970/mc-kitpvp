# 高音过载 FX_G 8/24
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.33 0.33 0.33 0.14 23 force
schedule function kitpvp:debug/fx_g_9 1t replace
