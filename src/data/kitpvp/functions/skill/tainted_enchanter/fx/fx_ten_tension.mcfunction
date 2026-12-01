# 最后一列即将停下
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.6 1.33 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 2.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 1.2 1.2 1.2 0.5 30 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:wax_on ~ ~1 ~ 1.0 1.0 1.0 0.4 20 force
