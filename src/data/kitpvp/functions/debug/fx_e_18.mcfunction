# 高音过载 FX_E 18/20
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.81 0.81 0.81 0.17 23 force
schedule function kitpvp:debug/fx_e_19 1t replace
