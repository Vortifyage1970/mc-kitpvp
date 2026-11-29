# 过载演出 FX_E 第 16/20 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.75 0.75 0.75 0.24 15 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"=&▒@$@▒░░░","color":"green"}
schedule function kitpvp:debug/fx_e_17 1t replace
