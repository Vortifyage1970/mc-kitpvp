# 过载演出 FX_G 第 15/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 1.0 2.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.3 0.3 0.3 0.19 26 force
execute as @p at @s run title @s actionbar {"text":"$#%##","color":"red"}
schedule function kitpvp:debug/fx_g_16 1t replace
