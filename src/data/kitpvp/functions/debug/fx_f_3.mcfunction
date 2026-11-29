# 过载演出 FX_F 第 3/14 拍
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1.0 2.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.89 0.89 0.89 0.35 15 force
execute as @p at @s run title @s actionbar {"text":"*@&@#&&","color":"light_purple"}
schedule function kitpvp:debug/fx_f_4 1t replace
