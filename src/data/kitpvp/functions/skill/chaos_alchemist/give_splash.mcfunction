# 幂等发放整套
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitChaosIpecac:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/chaos_alchemist/give_ipecac
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitChaosRelaxant:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/chaos_alchemist/give_relaxant
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitChaosAdrenaline:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/chaos_alchemist/give_adrenaline
