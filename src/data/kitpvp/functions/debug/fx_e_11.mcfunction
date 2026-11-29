# 老虎机·中密度 11/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 1.13 1.13 1.13 0.2 27 force
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 1.05 1.05 1.05 0.18 44 force
execute as @p at @s run playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.75 1.25 1
schedule function kitpvp:debug/fx_e_12 2t replace
