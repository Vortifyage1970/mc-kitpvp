# 过载演出 FX_E 第 12/20 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.59 0.59 0.59 0.13 13 force
execute as @p at @s run title @s actionbar {"text":"%$░*▓#","color":"light_purple"}
schedule function kitpvp:debug/fx_e_13 1t replace
