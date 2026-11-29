# 高音过载 FX_F 9/14
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.32 0.32 0.32 0.25 23 force
schedule function kitpvp:debug/fx_f_10 1t replace
