# 过载演出 FX_F 第 6/14 拍
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.34 0.34 0.34 0.36 24 force
execute as @p at @s run title @s actionbar {"text":"*@%+░▓","color":"red"}
schedule function kitpvp:debug/fx_f_7 1t replace
