# 老虎机 17/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.19 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.45 1.19 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 1.0 1.0 1.0 0.4 40 force
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.9 0.9 0.9 0.2 30 force
schedule function kitpvp:debug/fx_e_18 3t replace
