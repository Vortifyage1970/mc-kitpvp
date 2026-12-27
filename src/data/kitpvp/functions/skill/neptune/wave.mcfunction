execute on origin run tag @s add kitpvp.np_source
execute if entity @a[tag=kitpvp.np_source,tag=kitpvp.pve_fighting] run effect give @e[tag=kitpvp.pve_mob,distance=..3] minecraft:levitation 1 7 true
execute if entity @a[tag=kitpvp.np_source,tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival] run effect give @a[tag=kitpvp.selected,tag=!kitpvp.np_source,tag=!kitpvp.invincible,tag=!kitpvp.in_pve,gamemode=survival,distance=..3] minecraft:levitation 1 7 true
tag @a[tag=kitpvp.np_source] remove kitpvp.np_source
particle minecraft:snowflake ~ ~ ~ 0.15 0.15 0.15 0.02 3
