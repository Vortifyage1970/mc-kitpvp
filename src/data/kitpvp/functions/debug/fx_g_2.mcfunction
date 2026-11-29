# 高音过载 FX_G 2/24
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.45 0.45 0.45 0.29 17 force
schedule function kitpvp:debug/fx_g_3 1t replace
