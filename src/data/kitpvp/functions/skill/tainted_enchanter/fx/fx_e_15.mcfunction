# 老虎机·中密度 15/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.78 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 0.6 0.6 0.6 0.29 18 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:wax_on ~ ~1 ~ 0.9 0.9 0.9 0.28 22 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_16 2t replace
