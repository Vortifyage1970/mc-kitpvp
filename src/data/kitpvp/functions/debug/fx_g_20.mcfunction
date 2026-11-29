# 过载演出 FX_G 第 20/24 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.32 0.32 0.32 0.12 11 force
execute as @p at @s run title @s actionbar {"text":"▒+&&%","color":"yellow"}
schedule function kitpvp:debug/fx_g_21 1t replace
