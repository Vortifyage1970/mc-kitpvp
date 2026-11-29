# 过载演出 FX_E 第 4/20 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.56 0.56 0.56 0.19 28 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"%#░#▒+","color":"green"}
schedule function kitpvp:debug/fx_e_5 1t replace
