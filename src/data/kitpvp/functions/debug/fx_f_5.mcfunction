# 高音过载 FX_F 5/14
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:glow ~ ~1 ~ 0.68 0.68 0.68 0.28 22 force
schedule function kitpvp:debug/fx_f_6 1t replace
