# 高音过载 FX_G 20/24
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.6 0.6 0.6 0.4 15 force
schedule function kitpvp:debug/fx_g_21 1t replace
