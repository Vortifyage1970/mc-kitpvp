# 过载演出 FX_G 第 19/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1.0 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.33 0.33 0.33 0.24 21 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"#&&$▓=@","color":"aqua"}
schedule function kitpvp:debug/fx_g_20 1t replace
