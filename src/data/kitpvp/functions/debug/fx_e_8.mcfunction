# 过载演出 FX_E 第 8/20 拍
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.55 0.55 0.55 0.21 22 force
execute as @p at @s run title @s actionbar {"text":"▒░░#=","color":"gold"}
schedule function kitpvp:debug/fx_e_9 1t replace
