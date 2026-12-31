execute on origin run tag @s add kitpvp.np_source
execute if entity @a[tag=kitpvp.np_source,tag=kitpvp.pve_fighting] run effect give @e[tag=kitpvp.pve_mob,distance=..3] minecraft:levitation 1 7 true
execute if entity @a[tag=kitpvp.np_source,tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival] run effect give @a[tag=kitpvp.selected,tag=!kitpvp.np_source,tag=!kitpvp.invincible,tag=!kitpvp.in_pve,gamemode=survival,distance=..3] minecraft:levitation 1 7 true
execute if score #state kitpvp.game matches 1 if entity @a[tag=kitpvp.np_source,tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival] as @e[type=wolf,tag=!kitpvp.pve_mob,tag=!kitpvp.wave_unit,tag=!kitpvp.invincible,distance=..3] if data entity @s Health unless predicate kitpvp:combat_summon if data entity @s Owner run effect give @s minecraft:levitation 1 7 true
execute if score #state kitpvp.game matches 1 if entity @a[tag=kitpvp.np_source,tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival] as @e[type=!player,type=!armor_stand,tag=!kitpvp.pve_mob,tag=!kitpvp.wave_unit,tag=!kitpvp.invincible,distance=..3] if data entity @s Health if predicate kitpvp:combat_summon run effect give @s minecraft:levitation 1 7 true
tag @a[tag=kitpvp.np_source] remove kitpvp.np_source
particle minecraft:dust 0.18 0.62 1 1 ~ ~0 ~ 0.1 0.1 0.1 0 2 normal
