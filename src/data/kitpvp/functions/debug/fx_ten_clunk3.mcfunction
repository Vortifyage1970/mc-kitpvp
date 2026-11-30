# 第 3 列停下
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ 0.8 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 0.5 0.7 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.67 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.8 1.33 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 1.1 1.1 1.1 0.5 55 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:enchant ~ ~1 ~ 1.1 1.1 1.1 0.4 50 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.1 0.1 0.1 0.1 3 force
