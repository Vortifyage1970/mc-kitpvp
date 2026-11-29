# 狂堆 31/32
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 0.28 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.12 1
execute as @p at @s run playsound minecraft:entity.goat.horn_break master @s ~ ~ ~ 0.85 0.7 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 0.85 0.7 1
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.28 0.5 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.46 0.46 0.46 0.43 33 force
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.48 0.48 0.48 0.2 20 force
schedule function kitpvp:debug/fx_e_32 1t replace
