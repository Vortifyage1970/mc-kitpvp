# @s = 被诅咒剑命中的目标：累计 5 刀上整套诅咒
scoreboard players add @s kitpvp.mars_curse 1
particle minecraft:enchanted_hit ~ ~1 ~ 0.4 0.5 0.4 0.1 8 normal
execute if score @s kitpvp.mars_curse matches 4 at @s run particle minecraft:dust 0.9 0.04 0.02 1.8 ~ ~1.7 ~ 0.36 0.32 0.36 0.05 9 normal
execute if score @s kitpvp.mars_curse matches 5.. run function kitpvp:skill/mars/curse
