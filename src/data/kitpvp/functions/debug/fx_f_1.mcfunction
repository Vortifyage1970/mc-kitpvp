# 过载演出 FX_F 第 1/14 拍
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 1.0 1.26 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.47 0.47 0.47 0.25 25 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"*%*#$","color":"aqua"}
schedule function kitpvp:debug/fx_f_2 1t replace
