tag @s add kitpvp.ice_source
execute if entity @s[tag=kitpvp.pve_fighting] as @e[tag=kitpvp.pve_mob,distance=..6,scores={kitpvp.frost=40..},nbt={HurtTime:10s}] at @s run function kitpvp:skill/uranus/check
execute unless entity @s[tag=kitpvp.in_pve] as @e[type=wolf,tag=!kitpvp.pve_mob,tag=!kitpvp.wave_unit,tag=!kitpvp.invincible,distance=..6,scores={kitpvp.frost=40..},nbt={HurtTime:10s}] unless predicate kitpvp:combat_summon if data entity @s Owner at @s run function kitpvp:skill/uranus/check
execute unless entity @s[tag=kitpvp.in_pve] as @e[type=!player,type=!armor_stand,tag=!kitpvp.pve_mob,tag=!kitpvp.wave_unit,tag=!kitpvp.invincible,distance=..6,scores={kitpvp.frost=40..},nbt={HurtTime:10s}] if predicate kitpvp:combat_summon at @s run function kitpvp:skill/uranus/check
tag @s remove kitpvp.ice_source
