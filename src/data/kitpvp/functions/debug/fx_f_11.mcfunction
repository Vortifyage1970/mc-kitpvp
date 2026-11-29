# 高音过载 FX_F 11/14
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.46 0.46 0.46 0.37 30 force
schedule function kitpvp:debug/fx_f_12 1t replace
