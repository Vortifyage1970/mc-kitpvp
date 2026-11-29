# 高音过载 FX_F 4/14
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.81 0.81 0.81 0.2 16 force
schedule function kitpvp:debug/fx_f_5 1t replace
