# 过载演出 FX_F 第 7/14 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.6 0.6 0.6 0.15 21 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"%▓▓▓","color":"white"}
schedule function kitpvp:debug/fx_f_8 1t replace
