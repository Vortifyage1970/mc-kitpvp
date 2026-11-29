# 过载演出 FX_F 第 8/14 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.8 0.8 0.8 0.22 26 force
execute as @p at @s run title @s actionbar {"text":"##&#=░@&▓","color":"yellow"}
schedule function kitpvp:debug/fx_f_9 1t replace
