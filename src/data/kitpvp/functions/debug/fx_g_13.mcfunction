# 过载演出 FX_G 第 13/24 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 1.0 1.26 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.46 0.46 0.46 0.34 10 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"%$%&=#$*","color":"red"}
schedule function kitpvp:debug/fx_g_14 1t replace
