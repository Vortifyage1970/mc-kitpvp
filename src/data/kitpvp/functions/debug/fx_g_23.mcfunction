# 高音过载 FX_G 23/24
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:entity.armor_stand.hit master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.67 0.67 0.67 0.39 29 force
schedule function kitpvp:debug/fx_g_24 1t replace
