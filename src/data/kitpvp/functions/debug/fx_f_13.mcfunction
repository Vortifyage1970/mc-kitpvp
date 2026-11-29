# 高音过载 FX_F 13/14
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.8 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.89 0.89 0.89 0.25 30 force
schedule function kitpvp:debug/fx_f_14 1t replace
