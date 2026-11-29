# 高音过载 FX_F 10/14
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:entity.armor_stand.hit master @s ~ ~ ~ 0.9 1.8 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.56 0.56 0.56 0.38 26 force
schedule function kitpvp:debug/fx_f_11 1t replace
