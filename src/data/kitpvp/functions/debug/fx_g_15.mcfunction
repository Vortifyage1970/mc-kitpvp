# 高音过载 FX_G 15/24
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.cat.purr master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.46 0.46 0.46 0.31 12 force
schedule function kitpvp:debug/fx_g_16 1t replace
