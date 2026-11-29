# 高音过载 FX_E 1/20
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.59 0.59 0.59 0.19 20 force
schedule function kitpvp:debug/fx_e_2 1t replace
