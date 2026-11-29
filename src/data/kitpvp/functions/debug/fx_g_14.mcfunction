# 过载演出 FX_G 第 14/24 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.69 0.69 0.69 0.12 16 force
execute as @p at @s run title @s actionbar {"text":"=@▒%#=@&#","color":"green"}
schedule function kitpvp:debug/fx_g_15 1t replace
