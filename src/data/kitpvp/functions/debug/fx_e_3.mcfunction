# 过载演出 FX_E 第 3/20 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1.0 1.26 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.37 0.37 0.37 0.19 15 force
execute as @p at @s run title @s actionbar {"text":"+=#&▒*▒+","color":"red"}
schedule function kitpvp:debug/fx_e_4 1t replace
