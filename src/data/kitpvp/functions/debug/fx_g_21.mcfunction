# 过载演出 FX_G 第 21/24 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.3 0.3 0.3 0.33 30 force
execute as @p at @s run title @s actionbar {"text":"#▒$$","color":"red"}
schedule function kitpvp:debug/fx_g_22 1t replace
