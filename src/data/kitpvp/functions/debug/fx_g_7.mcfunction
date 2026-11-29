# 高音过载 FX_G 7/24
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:entity.parrot.imitate.parrot master @s ~ ~ ~ 0.9 1.4 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.38 0.38 0.38 0.28 20 force
schedule function kitpvp:debug/fx_g_8 1t replace
