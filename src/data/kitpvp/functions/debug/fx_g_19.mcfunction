# 高音过载 FX_G 19/24
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.37 0.37 0.37 0.35 25 force
schedule function kitpvp:debug/fx_g_20 1t replace
