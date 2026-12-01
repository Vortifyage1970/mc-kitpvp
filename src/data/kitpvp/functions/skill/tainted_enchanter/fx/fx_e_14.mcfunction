# 老虎机·中密度 14/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 0.94 0.94 0.94 0.32 16 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.25 20 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.fox.screech master @s ~ ~ ~ 0.75 1.1 1
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_15 2t replace
