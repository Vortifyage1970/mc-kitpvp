execute if score @s kitpvp.blows matches 170.. run function kitpvp:skill/charger/cow
execute if score @s kitpvp.walk4 matches 5.. run scoreboard players remove @s kitpvp.momentum 1
execute if score @s kitpvp.sprint4 matches 5.. run scoreboard players remove @s kitpvp.momentum 1
execute if score @s kitpvp.walk4 matches 5.. run scoreboard players set @s kitpvp.walk4 0
execute if score @s kitpvp.sprint4 matches 5.. run scoreboard players set @s kitpvp.sprint4 0
execute if predicate kitpvp:sneaking run scoreboard players add @s kitpvp.momentum 1
scoreboard players set #cows kitpvp.game 0
scoreboard players operation #owner kitpvp.game = @s kitpvp.bond
execute as @e[type=cow,tag=kitpvp.charge_cow] if score @s kitpvp.bond = #owner kitpvp.game run scoreboard players add #cows kitpvp.game 1
scoreboard players operation @s kitpvp.milk += #cows kitpvp.game
execute if score @s kitpvp.milk matches 3.. run scoreboard players add @s kitpvp.momentum 1
execute if score @s kitpvp.milk matches 3.. run scoreboard players set @s kitpvp.milk 0
execute if score @s kitpvp.momentum matches ..-1 run scoreboard players set @s kitpvp.momentum 0
execute if score @s kitpvp.momentum matches 401.. run scoreboard players set @s kitpvp.momentum 400
execute if score @s kitpvp.momentum matches 201.. if score @s kitpvp.burst matches 60.. run scoreboard players set @s kitpvp.momentum 0
execute if score @s kitpvp.momentum matches ..200 run scoreboard players set @s kitpvp.burst 0
execute if score @s kitpvp.momentum matches 201.. run effect give @s minecraft:strength 2 0 true
execute if score @s kitpvp.momentum matches 41..80 run effect give @s minecraft:speed 1 0 true
execute if score @s kitpvp.momentum matches 81..160 run effect give @s minecraft:speed 1 1 true
execute if score @s kitpvp.momentum matches 161..200 run effect give @s minecraft:speed 1 2 true
execute if score @s kitpvp.momentum matches 201.. run effect give @s minecraft:speed 1 3 true
title @s actionbar [{"text": "动能 "}, {"score": {"name": "@s", "objective": "kitpvp.momentum"}}, {"text": "/400"}]
