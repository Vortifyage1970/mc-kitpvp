execute if score @s kitpvp.blows matches 1.. run function kitpvp:skill/fighter/hit
execute if score @s kitpvp.cast4 matches 1.. if entity @s[nbt={SelectedItem:{tag:{fistRod:1b}}}] run function kitpvp:skill/fighter/cast
scoreboard players set @s kitpvp.cast4 0
execute if score @s kitpvp.stance matches 0 run effect give @s minecraft:resistance 1 0 true
execute if score @s kitpvp.stance matches 0 if score @s kitpvp.empowered matches 0 run effect give @s minecraft:strength 1 0 true
title @s actionbar [{"text": "拳力 "}, {"score": {"name": "@s", "objective": "kitpvp.fist"}}, {"text": "/8   我无 "}, {"score": {"name": "@s", "objective": "kitpvp.fistBank"}}, {"text": "   成长 "}, {"score": {"name": "@s", "objective": "kitpvp.growth"}}, {"text": "/5"}]
