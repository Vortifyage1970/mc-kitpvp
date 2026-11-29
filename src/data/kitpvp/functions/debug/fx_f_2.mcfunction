# 高音过载 FX_F 2/14
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.74 0.74 0.74 0.2 24 force
schedule function kitpvp:debug/fx_f_3 1t replace
