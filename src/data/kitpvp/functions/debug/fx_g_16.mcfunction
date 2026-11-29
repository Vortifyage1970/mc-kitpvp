# 高音过载 FX_G 16/24
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.73 0.73 0.73 0.25 22 force
schedule function kitpvp:debug/fx_g_17 1t replace
