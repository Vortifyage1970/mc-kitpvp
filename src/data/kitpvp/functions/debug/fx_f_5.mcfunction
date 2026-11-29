# 过载演出 FX_F 第 5/14 拍
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.39 0.39 0.39 0.38 28 force
execute as @p at @s run title @s actionbar {"text":"&▒%▓░@▒%▓","color":"green"}
schedule function kitpvp:debug/fx_f_6 1t replace
