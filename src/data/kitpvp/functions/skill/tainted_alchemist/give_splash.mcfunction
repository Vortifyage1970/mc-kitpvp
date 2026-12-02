# 幂等发放整套：数量按背包真实值读，缺哪种补哪种
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitTaintedWeak:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/tainted_alchemist/give_weak
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitTaintedSlow:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/tainted_alchemist/give_slow
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitTaintedHurt:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/tainted_alchemist/give_hurt
