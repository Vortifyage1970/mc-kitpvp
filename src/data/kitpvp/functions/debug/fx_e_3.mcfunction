# 高音过载 FX_E 3/20
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.armor_stand.hit master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.39 0.39 0.39 0.11 17 force
schedule function kitpvp:debug/fx_e_4 1t replace
