# 高音过载 FX_E 2/20
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.62 0.62 0.62 0.15 23 force
schedule function kitpvp:debug/fx_e_3 1t replace
