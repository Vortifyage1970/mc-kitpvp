execute if score @s kitpvp.empowered matches 1 run effect clear @s minecraft:strength
scoreboard players set @s kitpvp.empowered 0
scoreboard players set @s kitpvp.blows 0
scoreboard players add @s kitpvp.fist 1
execute if score @s kitpvp.growth matches 5 run scoreboard players add @s kitpvp.fist 1
execute if score @s kitpvp.fist matches 8.. if score @s kitpvp.growth matches 5 run function kitpvp:skill/fighter/power
execute if score @s kitpvp.fist matches 8.. unless score @s kitpvp.growth matches 5 run scoreboard players add @s kitpvp.fistBank 1
execute if score @s kitpvp.fist matches 8.. unless score @s kitpvp.growth matches 5 run function kitpvp:skill/fighter/give_power
execute if score @s kitpvp.fist matches 8.. run scoreboard players set @s kitpvp.fist 0
