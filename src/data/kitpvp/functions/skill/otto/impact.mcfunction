function kitpvp:fx/impact
scoreboard players set #impact kitpvp.game 0
tag @s add kitpvp.otto_source
execute if entity @s[tag=kitpvp.pve_fighting] as @e[tag=kitpvp.pve_mob,distance=..4] run function kitpvp:skill/otto/damage
execute unless entity @s[tag=kitpvp.in_pve] as @a[gamemode=survival,tag=kitpvp.selected,tag=!kitpvp.otto_source,tag=!kitpvp.in_pve,tag=!kitpvp.invincible,tag=!kitpvp.respawn_pending,scores={kitpvp.alive=1},distance=..4] run function kitpvp:skill/otto/damage
tag @s remove kitpvp.otto_source
execute if score #impact kitpvp.game matches 1 run function kitpvp:skill/otto/hit
execute at @s run particle minecraft:cloud ~ ~0.25 ~ 0.36 0.32 0.36 0.05 12 normal
