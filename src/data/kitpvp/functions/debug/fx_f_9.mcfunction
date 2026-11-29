# 过载演出 FX_F 第 9/14 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1.0 1.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.7 0.7 0.7 0.21 26 force
execute as @p at @s run title @s actionbar {"text":"+#%▓$░","color":"light_purple"}
schedule function kitpvp:debug/fx_f_10 1t replace
