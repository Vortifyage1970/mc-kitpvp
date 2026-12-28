execute if score @s kitpvp.blows matches 1.. run function kitpvp:skill/fighter/hit
execute if score @s kitpvp.ft_use matches 1.. run function kitpvp:skill/fighter/toggle
scoreboard players set @s kitpvp.ft_use 0
execute if score @s kitpvp.stance matches 0 run effect give @s minecraft:resistance 1 1 true
execute if score @s kitpvp.stance matches 0 if score @s kitpvp.empowered matches 0 run effect give @s minecraft:strength 1 0 true
execute if score @s kitpvp.ft_power matches 1.. if score @s kitpvp.fistBank matches 1.. if score @s kitpvp.empowered matches 1 run function kitpvp:skill/fighter/give_power
execute if score @s kitpvp.ft_power matches 1.. if score @s kitpvp.fistBank matches 1.. if score @s kitpvp.empowered matches 0 run function kitpvp:skill/fighter/spend
scoreboard players set @s kitpvp.ft_power 0
