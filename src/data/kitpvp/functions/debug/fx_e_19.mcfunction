# 过载演出 FX_E 第 19/20 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1.0 2.0 1
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.41 0.41 0.41 0.1 14 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"$+▒*▓","color":"gold"}
schedule function kitpvp:debug/fx_e_20 1t replace
