# 高音过载 FX_F 12/14
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:entity.armor_stand.hit master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.89 0.89 0.89 0.16 21 force
schedule function kitpvp:debug/fx_f_13 1t replace
