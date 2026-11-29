# 过载演出 FX_G 第 16/24 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.41 0.41 0.41 0.17 23 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"+░@▓","color":"light_purple"}
schedule function kitpvp:debug/fx_g_17 1t replace
