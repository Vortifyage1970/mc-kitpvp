# 过载演出 FX_E 第 10/20 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.36 0.36 0.36 0.29 11 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"#$░▒","color":"gold"}
schedule function kitpvp:debug/fx_e_11 1t replace
