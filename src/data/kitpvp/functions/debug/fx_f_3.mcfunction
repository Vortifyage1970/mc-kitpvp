# 高音过载 FX_F 3/14
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.4 0.4 0.4 0.11 15 force
schedule function kitpvp:debug/fx_f_4 1t replace
