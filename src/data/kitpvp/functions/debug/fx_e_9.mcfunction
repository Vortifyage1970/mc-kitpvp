# 高音过载 FX_E 9/20
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:entity.cat.purr master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.69 0.69 0.69 0.4 23 force
schedule function kitpvp:debug/fx_e_10 1t replace
