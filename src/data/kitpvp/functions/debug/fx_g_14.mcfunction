# 高音过载 FX_G 14/24
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.39 0.39 0.39 0.25 28 force
schedule function kitpvp:debug/fx_g_15 1t replace
