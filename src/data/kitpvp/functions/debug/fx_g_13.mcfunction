# 高音过载 FX_G 13/24
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.85 0.85 0.85 0.22 13 force
schedule function kitpvp:debug/fx_g_14 1t replace
