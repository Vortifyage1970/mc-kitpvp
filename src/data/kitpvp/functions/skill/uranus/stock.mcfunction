execute if score @s kitpvp.ur_snow matches 0 store result score #stock kitpvp.game run clear @s minecraft:snowball{KitFrost:1b} 0
execute if score @s kitpvp.ur_snow matches 0 if score #stock kitpvp.game matches ..11 run scoreboard players set @s kitpvp.ur_snow 20
execute if score @s kitpvp.ur_snow matches 1 run function kitpvp:skill/uranus/refill_ur_snow
execute if score @s kitpvp.ur_snow matches 2.. run scoreboard players remove @s kitpvp.ur_snow 1
execute if score @s kitpvp.ur_bee matches 0 store result score #stock kitpvp.game run clear @s minecraft:bee_spawn_egg{KitDrone:1b} 0
execute if score @s kitpvp.ur_bee matches 0 if score #stock kitpvp.game matches ..1 run scoreboard players set @s kitpvp.ur_bee 1800
execute if score @s kitpvp.ur_bee matches 1 run function kitpvp:skill/uranus/refill_ur_bee
execute if score @s kitpvp.ur_bee matches 2.. run scoreboard players remove @s kitpvp.ur_bee 1
