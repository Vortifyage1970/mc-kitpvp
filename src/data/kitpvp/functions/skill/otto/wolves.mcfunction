scoreboard players set @s kitpvp.wolves 0
summon minecraft:wolf ~ ~ ~ {Tags:["kitpvp.otto_wolf","kitpvp.fresh_wolf"],Health:8f}
summon minecraft:wolf ~ ~ ~ {Tags:["kitpvp.otto_wolf","kitpvp.fresh_wolf"],Health:8f}
summon minecraft:wolf ~ ~ ~ {Tags:["kitpvp.otto_wolf","kitpvp.fresh_wolf"],Health:10f}
data modify storage kitpvp:otto owner set from entity @s UUID
execute as @e[type=wolf,tag=kitpvp.fresh_wolf] run data modify entity @s Owner set from storage kitpvp:otto owner
execute if entity @s[type=player] run function kitpvp:util/read_owner
execute if entity @s[type=player] as @e[tag=kitpvp.fresh_wolf,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob] run function kitpvp:util/bind_owner
tag @e[type=wolf,tag=kitpvp.fresh_wolf] remove kitpvp.fresh_wolf
