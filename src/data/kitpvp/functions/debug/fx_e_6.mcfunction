# 过载演出 FX_E 第 6/20 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.34 0.34 0.34 0.13 18 force
execute as @p at @s run title @s actionbar {"text":"=▒▓%=+=$%","color":"green"}
schedule function kitpvp:debug/fx_e_7 1t replace
