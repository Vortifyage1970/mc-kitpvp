# 过载演出 FX_G 第 5/24 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.34 0.34 0.34 0.22 28 force
execute as @p at @s run title @s actionbar {"text":"@%▓%▒▓","color":"red"}
schedule function kitpvp:debug/fx_g_6 1t replace
