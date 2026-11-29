# 狂堆 11/32
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.15 0.6 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.81 0.81 0.81 0.21 31 force
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.46 0.46 0.46 0.21 14 force
schedule function kitpvp:debug/fx_e_12 1t replace
