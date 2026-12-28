execute if score @s kitpvp.momentum matches 160.. run function kitpvp:skill/otto/impact
execute if score @s kitpvp.momentum matches 40.. run effect clear @s minecraft:speed
execute if score @s kitpvp.momentum matches 160.. run effect clear @s minecraft:weakness
execute if score @s kitpvp.momentum matches 400 run effect clear @s minecraft:glowing
scoreboard players set @s kitpvp.momentum 0
