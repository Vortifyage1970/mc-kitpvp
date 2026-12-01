# 老虎机·中密度 8/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.67 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.33 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:enchant ~ ~1 ~ 0.85 0.85 0.85 0.2 12 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:enchant ~ ~1 ~ 1.03 1.03 1.03 0.18 11 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.cat.ambient master @s ~ ~ ~ 0.75 1.05 1
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_9 1t replace
