scoreboard players remove @s kitpvp.fistBank 1
execute if score @s kitpvp.growth matches ..4 run scoreboard players add @s kitpvp.growth 1
function kitpvp:skill/fighter/power
execute if score @s kitpvp.growth matches 5 run clear @s minecraft:salmon_spawn_egg{KitFighterPower:1b}
execute if score @s kitpvp.growth matches 5 run scoreboard players set @s kitpvp.fistBank 0
