# 过载演出 FX_G 第 8/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.84 0.84 0.84 0.25 17 force
execute as @p at @s run title @s actionbar {"text":"$@░*##","color":"green"}
schedule function kitpvp:debug/fx_g_9 1t replace
