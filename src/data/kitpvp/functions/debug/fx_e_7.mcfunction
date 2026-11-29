# 高音过载 FX_E 7/20
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.cat.purr master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.87 0.87 0.87 0.39 28 force
schedule function kitpvp:debug/fx_e_8 1t replace
