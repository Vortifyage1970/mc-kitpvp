# 老虎机·中密度 1/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.95 0.95 0.95 0.16 11 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:wax_on ~ ~1 ~ 0.65 0.65 0.65 0.32 14 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_2 1t replace
