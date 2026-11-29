# 过载演出 FX_F 第 10/14 拍
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.49 0.49 0.49 0.11 19 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"░▓&@▒$","color":"gold"}
schedule function kitpvp:debug/fx_f_11 1t replace
