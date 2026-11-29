# 高音过载 FX_G 4/24
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.44 0.44 0.44 0.19 22 force
schedule function kitpvp:debug/fx_g_5 1t replace
