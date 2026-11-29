# 高音过载 FX_G 12/24
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.62 0.62 0.62 0.37 28 force
schedule function kitpvp:debug/fx_g_13 1t replace
