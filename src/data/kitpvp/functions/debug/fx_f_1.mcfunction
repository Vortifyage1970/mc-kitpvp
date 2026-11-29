# 高音过载 FX_F 1/14
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:entity.cat.purr master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.58 0.58 0.58 0.33 30 force
schedule function kitpvp:debug/fx_f_2 1t replace
