scoreboard players set @s kitpvp.wolves 0
summon minecraft:wolf ~ ~ ~ {Tags:["kitpvp.otto_wolf","kitpvp.fresh_wolf"],Health:8f}
summon minecraft:wolf ~ ~ ~ {Tags:["kitpvp.otto_wolf","kitpvp.fresh_wolf"],Health:8f}
summon minecraft:wolf ~ ~ ~ {Tags:["kitpvp.otto_wolf","kitpvp.fresh_wolf"],Health:10f}
data modify storage kitpvp:otto owner set from entity @s UUID
execute as @e[type=wolf,tag=kitpvp.fresh_wolf] run data modify entity @s Owner set from storage kitpvp:otto owner
tag @e[type=wolf,tag=kitpvp.fresh_wolf] remove kitpvp.fresh_wolf
