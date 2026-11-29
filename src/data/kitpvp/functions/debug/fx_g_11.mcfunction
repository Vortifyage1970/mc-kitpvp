# 高音过载 FX_G 11/24
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:entity.parrot.imitate.parrot master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.5 0.5 0.5 0.33 27 force
schedule function kitpvp:debug/fx_g_12 1t replace
