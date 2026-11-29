# 过载演出 FX_F 第 13/14 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1.0 2.0 1
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.57 0.57 0.57 0.12 10 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"=#$%▓$▒*","color":"light_purple"}
schedule function kitpvp:debug/fx_f_14 1t replace
