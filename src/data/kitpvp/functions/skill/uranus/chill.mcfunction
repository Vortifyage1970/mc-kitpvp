execute if score @s kitpvp.frost matches 31.. run scoreboard players set @s kitpvp.frost 30
execute if score @s kitpvp.frost matches 5..9 run effect give @s minecraft:slowness 1 0 true
execute if score @s kitpvp.frost matches 10..14 run effect give @s minecraft:slowness 1 1 true
execute if score @s kitpvp.frost matches 15..19 run effect give @s minecraft:slowness 1 2 true
execute if score @s kitpvp.frost matches 20..24 run effect give @s minecraft:slowness 1 3 true
execute if score @s kitpvp.frost matches 25..29 run effect give @s minecraft:slowness 1 4 true
execute if score @s kitpvp.frost matches 30..34 run effect give @s minecraft:slowness 1 5 true
execute if score @s kitpvp.frost matches 30 run particle minecraft:snowflake ~ ~1 ~ 0.36 0.52 0.36 0.01 3 normal
scoreboard players remove @s kitpvp.thaw 1
execute if score @s kitpvp.thaw matches 0 run scoreboard players set @s kitpvp.frost 0
