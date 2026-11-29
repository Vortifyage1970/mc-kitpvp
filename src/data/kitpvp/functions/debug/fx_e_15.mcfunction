# 老虎机·中密度 15/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.6 0.6 0.6 0.29 36 force
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.9 0.9 0.9 0.28 43 force
execute as @p at @s run playsound minecraft:entity.cat.purr master @s ~ ~ ~ 0.35 0.94 1
schedule function kitpvp:debug/fx_e_16 2t replace
