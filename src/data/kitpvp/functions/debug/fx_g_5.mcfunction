# 高音过载 FX_G 5/24
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.goat.horn_break master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.53 0.53 0.53 0.22 25 force
schedule function kitpvp:debug/fx_g_6 1t replace
