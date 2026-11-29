# 高音过载 FX_G 3/24
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.9 1.8 1
execute as @p at @s run playsound minecraft:entity.parrot.imitate.parrot master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.3 0.3 0.24 19 force
schedule function kitpvp:debug/fx_g_4 1t replace
