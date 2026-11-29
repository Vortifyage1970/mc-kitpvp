# FX_L 7/20
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 0.9 1.5 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.5 0.5 0.5 0.2 14 force
schedule function kitpvp:debug/fx_l_8 1t replace
