# 高音过载 FX_G 18/24
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.54 0.54 0.54 0.22 14 force
schedule function kitpvp:debug/fx_g_19 1t replace
