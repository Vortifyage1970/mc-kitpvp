# 过载演出 FX_E 第 9/20 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.39 0.39 0.39 0.26 29 force
execute as @p at @s run title @s actionbar {"text":"░*+==▓","color":"aqua"}
schedule function kitpvp:debug/fx_e_10 1t replace
