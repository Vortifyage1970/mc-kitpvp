# 过载演出 FX_G 第 6/24 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.41 0.41 0.41 0.21 23 force
execute as @p at @s run title @s actionbar {"text":"=@**#▒▓@$+","color":"red"}
schedule function kitpvp:debug/fx_g_7 1t replace
