# 高音过载 FX_E 17/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.56 0.56 0.56 0.12 14 force
schedule function kitpvp:debug/fx_e_18 1t replace
