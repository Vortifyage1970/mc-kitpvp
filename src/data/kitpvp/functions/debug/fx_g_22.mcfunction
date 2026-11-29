# 高音过载 FX_G 22/24
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.31 0.31 0.31 0.34 21 force
schedule function kitpvp:debug/fx_g_23 1t replace
