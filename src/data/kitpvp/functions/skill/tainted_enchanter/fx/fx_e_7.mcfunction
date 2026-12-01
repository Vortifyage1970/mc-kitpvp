# 老虎机·中密度 7/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.59 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 0.79 0.79 0.79 0.39 18 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:wax_on ~ ~1 ~ 1.13 1.13 1.13 0.24 10 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_8 1t replace
