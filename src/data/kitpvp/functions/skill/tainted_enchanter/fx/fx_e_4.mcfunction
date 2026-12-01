# 老虎机·中密度 4/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.75 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:enchant ~ ~1 ~ 1.18 1.18 1.18 0.17 18 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 0.8 0.8 0.8 0.2 22 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_5 1t replace
