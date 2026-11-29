# 高音过载 FX_F 7/14
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.68 0.68 0.68 0.15 28 force
schedule function kitpvp:debug/fx_f_8 1t replace
