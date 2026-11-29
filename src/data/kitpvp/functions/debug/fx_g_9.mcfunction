# 高音过载 FX_G 9/24
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:glow ~ ~1 ~ 0.85 0.85 0.85 0.28 22 force
schedule function kitpvp:debug/fx_g_10 1t replace
