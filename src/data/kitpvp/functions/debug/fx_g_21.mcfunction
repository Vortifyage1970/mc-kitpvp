# 高音过载 FX_G 21/24
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.43 0.43 0.43 0.38 24 force
schedule function kitpvp:debug/fx_g_22 1t replace
