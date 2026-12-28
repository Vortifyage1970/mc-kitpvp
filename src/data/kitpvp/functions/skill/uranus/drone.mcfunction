execute if entity @s[tag=kitpvp.frost_new] if entity @a[tag=kitpvp.pve_fighting,distance=..12] run tag @s add kitpvp.frost_pve
execute if entity @s[tag=kitpvp.frost_new] run effect give @s minecraft:resistance infinite 0 true
tag @s remove kitpvp.frost_new
scoreboard players remove @s kitpvp.thaw 1
execute if score @s kitpvp.thaw matches ..0 run function kitpvp:skill/uranus/aura
execute if score @s kitpvp.thaw matches ..0 run scoreboard players set @s kitpvp.thaw 20
execute if entity @s[tag=kitpvp.soul_drone] run scoreboard players remove @s kitpvp.ur_life 1
execute if entity @s[tag=kitpvp.soul_drone,scores={kitpvp.ur_life=..0}] run kill @s
