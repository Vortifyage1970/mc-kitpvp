# 过载演出 FX_G 第 4/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.48 0.48 0.48 0.14 21 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"▒&▓&&@","color":"green"}
schedule function kitpvp:debug/fx_g_5 1t replace
