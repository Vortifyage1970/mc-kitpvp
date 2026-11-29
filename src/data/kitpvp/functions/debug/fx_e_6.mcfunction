# 高音过载 FX_E 6/20
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.44 0.44 0.44 0.33 17 force
schedule function kitpvp:debug/fx_e_7 1t replace
