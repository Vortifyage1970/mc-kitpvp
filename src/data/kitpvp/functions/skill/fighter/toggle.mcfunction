scoreboard players add @s kitpvp.stance 1
execute if score @s kitpvp.stance matches 2 run scoreboard players set @s kitpvp.stance 0
execute unless entity @s[tag=kitpvp.invincible] run effect clear @s minecraft:resistance
execute if score @s kitpvp.empowered matches 0 run effect clear @s minecraft:strength
function kitpvp:skill/fighter/gear
