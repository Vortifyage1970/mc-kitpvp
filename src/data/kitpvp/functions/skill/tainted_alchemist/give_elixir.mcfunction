# 幂等发放每条命一套秘药：数量按背包真实值读，缺哪种补哪种（重生补满也走这里）
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitTaintedPoison:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/tainted_alchemist/give_elixir_poison
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitTaintedWither:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/tainted_alchemist/give_elixir_wither
scoreboard players set @s kitpvp.tmp 0
execute store result score @s kitpvp.tmp run clear @s minecraft:splash_potion{KitTaintedJump:1b} 0
execute if score @s kitpvp.tmp matches ..0 run function kitpvp:skill/tainted_alchemist/give_elixir_jump
