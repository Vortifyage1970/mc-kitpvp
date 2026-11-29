# 过载演出 FX_E 第 5/20 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 1.0 1.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.61 0.61 0.61 0.15 20 force
execute as @p at @s run title @s actionbar {"text":"@▓=▒*+&","color":"gold"}
schedule function kitpvp:debug/fx_e_6 1t replace
