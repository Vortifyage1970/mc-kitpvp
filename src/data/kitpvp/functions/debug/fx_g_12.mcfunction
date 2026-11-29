# 过载演出 FX_G 第 12/24 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.84 0.84 0.84 0.13 11 force
execute as @p at @s run title @s actionbar {"text":"░#+▓=%░=%*","color":"red"}
schedule function kitpvp:debug/fx_g_13 1t replace
