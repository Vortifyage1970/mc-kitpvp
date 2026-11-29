# 过载演出 FX_E 第 1/20 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 1.0 1.0 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.65 0.65 0.65 0.37 16 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"@@▒#","color":"red"}
schedule function kitpvp:debug/fx_e_2 1t replace
