# 滚轮：1 列仍在转
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.6 0.67 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.35 9 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 1.0 1.0 1.0 0.35 6 force
