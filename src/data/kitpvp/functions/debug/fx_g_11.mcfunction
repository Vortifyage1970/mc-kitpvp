# 过载演出 FX_G 第 11/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1.0 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.34 0.34 0.34 0.38 26 force
execute as @p at @s run title @s actionbar {"text":"$#▒#░░*","color":"white"}
schedule function kitpvp:debug/fx_g_12 1t replace
