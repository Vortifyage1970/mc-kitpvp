# 过载演出 FX_G 第 10/24 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.77 0.77 0.77 0.35 12 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"@@=$@","color":"yellow"}
schedule function kitpvp:debug/fx_g_11 1t replace
