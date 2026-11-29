# 高音过载 FX_E 13/20
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.67 0.67 0.67 0.31 29 force
schedule function kitpvp:debug/fx_e_14 1t replace
