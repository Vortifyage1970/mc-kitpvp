scoreboard players set #impact kitpvp.game 1
execute if score @a[tag=kitpvp.otto_source,limit=1] kitpvp.momentum matches 160..399 run damage @s 6 minecraft:indirect_magic by @a[tag=kitpvp.otto_source,limit=1]
execute if score @a[tag=kitpvp.otto_source,limit=1] kitpvp.momentum matches 400 run damage @s 12 minecraft:indirect_magic by @a[tag=kitpvp.otto_source,limit=1]
