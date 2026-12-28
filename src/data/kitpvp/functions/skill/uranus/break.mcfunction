scoreboard players set @s kitpvp.frost 0
tag @s remove kitpvp.frozen
scoreboard players set @s kitpvp.thaw 0
particle minecraft:block minecraft:packed_ice ~ ~1 ~ 0.35 0.5 0.35 0.12 35 normal
playsound minecraft:block.glass.break player @a[distance=..20] ~ ~ ~ 1 0.8
tag @s add kitpvp.ice_target
execute on attacker run damage @e[tag=kitpvp.ice_target,limit=1,sort=nearest] 7 minecraft:sting by @s
tag @s remove kitpvp.ice_target
