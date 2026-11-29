# 过载演出 FX_G 第 22/24 拍
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.78 0.78 0.78 0.32 14 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"&&$&+","color":"aqua"}
schedule function kitpvp:debug/fx_g_23 1t replace
