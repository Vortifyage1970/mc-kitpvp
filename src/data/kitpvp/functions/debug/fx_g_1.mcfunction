# 高音过载 FX_G 1/24
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:entity.cat.purr master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:entity.parrot.imitate.parrot master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.71 0.71 0.71 0.21 15 force
schedule function kitpvp:debug/fx_g_2 1t replace
