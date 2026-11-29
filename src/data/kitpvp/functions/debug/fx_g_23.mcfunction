# 过载演出 FX_G 第 23/24 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1.0 1.26 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.34 0.34 0.34 0.11 27 force
execute as @p at @s run title @s actionbar {"text":"░@▒▒%+","color":"aqua"}
schedule function kitpvp:debug/fx_g_24 1t replace
