# FX_L 14/20
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.9 1.19 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.8 1.8 1
execute as @p at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.5 0.5 0.5 0.2 14 force
schedule function kitpvp:debug/fx_l_15 1t replace
