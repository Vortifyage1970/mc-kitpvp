# 过载演出 FX_F 第 4/14 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.58 0.58 0.58 0.31 22 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"+%*▒▒#▒▒","color":"yellow"}
schedule function kitpvp:debug/fx_f_5 1t replace
