# 过载演出 FX_E 第 2/20 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.37 0.37 0.37 0.17 30 force
execute as @p at @s run title @s actionbar {"text":"++@▓","color":"aqua"}
schedule function kitpvp:debug/fx_e_3 1t replace
