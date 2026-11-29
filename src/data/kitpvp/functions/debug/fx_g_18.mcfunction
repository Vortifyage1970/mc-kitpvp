# 过载演出 FX_G 第 18/24 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.49 0.49 0.49 0.32 21 force
execute as @p at @s run title @s actionbar {"text":"░▒▓▒%▒&","color":"yellow"}
schedule function kitpvp:debug/fx_g_19 1t replace
