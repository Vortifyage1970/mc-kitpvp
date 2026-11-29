# 高音过载 FX_G 10/24
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.38 0.38 0.38 0.35 19 force
schedule function kitpvp:debug/fx_g_11 1t replace
