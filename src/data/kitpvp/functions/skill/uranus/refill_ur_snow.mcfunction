execute store result score #stock kitpvp.game run clear @s minecraft:snowball{KitFrost:1b} 0
execute if score #stock kitpvp.game matches ..15 run give @s minecraft:snowball{KitFrost:1b} 1
scoreboard players set @s kitpvp.ur_snow 0
