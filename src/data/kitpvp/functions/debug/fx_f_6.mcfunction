# 高音过载 FX_F 6/14
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:entity.goat.horn_break master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.75 0.75 0.75 0.11 15 force
schedule function kitpvp:debug/fx_f_7 1t replace
