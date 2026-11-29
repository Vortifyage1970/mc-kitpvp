# 高音过载 FX_E 8/20
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.goat.horn_break master @s ~ ~ ~ 0.9 1.8 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.41 0.41 0.41 0.22 28 force
schedule function kitpvp:debug/fx_e_9 1t replace
