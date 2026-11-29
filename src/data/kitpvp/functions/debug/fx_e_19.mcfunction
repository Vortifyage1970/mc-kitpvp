# 高音过载 FX_E 19/20
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.9 1.8 1
execute as @p at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.41 0.41 0.41 0.17 22 force
schedule function kitpvp:debug/fx_e_20 1t replace
