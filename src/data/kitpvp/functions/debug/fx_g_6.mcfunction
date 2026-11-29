# 高音过载 FX_G 6/24
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.78 0.78 0.78 0.38 16 force
schedule function kitpvp:debug/fx_g_7 1t replace
