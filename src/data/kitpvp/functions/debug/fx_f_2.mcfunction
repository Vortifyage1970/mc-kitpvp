# 过载演出 FX_F 第 2/14 拍
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.44 0.44 0.44 0.12 19 force
execute as @p at @s run title @s actionbar {"text":"░==&","color":"white"}
schedule function kitpvp:debug/fx_f_3 1t replace
