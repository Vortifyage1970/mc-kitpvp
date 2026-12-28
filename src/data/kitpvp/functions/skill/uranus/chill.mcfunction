# A full stack has a fixed window. Neither aura nor snow refreshes the decay clock.
execute if score @s kitpvp.frost matches 40.. unless entity @s[tag=kitpvp.frozen] run scoreboard players set @s kitpvp.thaw 40
execute if score @s kitpvp.frost matches 40.. run tag @s add kitpvp.frozen
execute if score @s kitpvp.frost matches 41.. run scoreboard players set @s kitpvp.frost 40
execute if score @s kitpvp.frost matches 8..15 run effect give @s minecraft:slowness 1 0 true
execute if score @s kitpvp.frost matches 16..23 run effect give @s minecraft:slowness 1 1 true
execute if score @s kitpvp.frost matches 24..31 run effect give @s minecraft:slowness 1 2 true
execute if score @s kitpvp.frost matches 32..39 run effect give @s minecraft:slowness 1 3 true
execute if score @s kitpvp.frost matches 40..47 run effect give @s minecraft:slowness 1 4 true
execute if score @s kitpvp.frost matches 40 run particle minecraft:snowflake ~ ~1 ~ 0.36 0.52 0.36 0.01 3 normal
scoreboard players remove @s kitpvp.thaw 1
execute if score @s kitpvp.thaw matches 0 if score @s kitpvp.frost matches 40 run scoreboard players set @s kitpvp.frost 0
execute if score @s kitpvp.thaw matches 0 if score @s kitpvp.frost matches 1.. run scoreboard players remove @s kitpvp.frost 1
execute if score @s kitpvp.thaw matches 0 if score @s kitpvp.frost matches 1.. run scoreboard players set @s kitpvp.thaw 5
execute if score @s kitpvp.frost matches 0 run tag @s remove kitpvp.frozen
