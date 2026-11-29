# 高音过载 FX_E 15/20
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:entity.parrot.imitate.parrot master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.6 0.6 0.6 0.15 24 force
schedule function kitpvp:debug/fx_e_16 1t replace
