# 过载演出 FX_G 第 7/24 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1.0 1.26 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.58 0.58 0.58 0.2 19 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"=%@=#%$*=","color":"yellow"}
schedule function kitpvp:debug/fx_g_8 1t replace
