# 高音过载 FX_E 11/20
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.armor_stand.hit master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.52 0.52 0.52 0.11 27 force
schedule function kitpvp:debug/fx_e_12 1t replace
