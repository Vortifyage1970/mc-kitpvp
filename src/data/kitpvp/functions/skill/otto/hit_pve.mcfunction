execute if score @s kitpvp.momentum matches ..399 run damage @e[tag=kitpvp.pve_mob,distance=..4,sort=nearest,limit=1] 6 minecraft:magic by @s
execute if score @s kitpvp.momentum matches 400 run damage @e[tag=kitpvp.pve_mob,distance=..4,sort=nearest,limit=1] 12 minecraft:magic by @s
execute if score @s kitpvp.momentum matches 400 run scoreboard players set @s kitpvp.wolves 1
scoreboard players set @s kitpvp.bump 40
playsound minecraft:entity.player.attack.knockback player @a[distance=..12] ~ ~ ~ 1 1
