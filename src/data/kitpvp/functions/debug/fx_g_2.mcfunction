# 过载演出 FX_G 第 2/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.49 0.49 0.49 0.13 25 force
execute as @p at @s run title @s actionbar {"text":"$▒*$%@","color":"red"}
schedule function kitpvp:debug/fx_g_3 1t replace
