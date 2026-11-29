# 过载演出 FX_G 第 1/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.64 0.64 0.64 0.1 11 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"=▒#=$%","color":"green"}
schedule function kitpvp:debug/fx_g_2 1t replace
