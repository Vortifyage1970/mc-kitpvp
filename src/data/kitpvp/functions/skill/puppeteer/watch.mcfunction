execute if score @s kitpvp.waitSoul matches 0 run function kitpvp:skill/puppeteer/start
scoreboard players operation #owner kitpvp.game = @s kitpvp.bond
execute as @e[type=skeleton,tag=kitpvp.puppet] if score @s kitpvp.bond = #owner kitpvp.game run tag @s add kitpvp.my_puppet
scoreboard players remove @s kitpvp.waitSoul 1
execute if score @s kitpvp.waitSoul matches 20 at @e[tag=kitpvp.my_puppet] run particle minecraft:soul ~ ~1.35 ~ 0.36 0.32 0.36 0.05 7 normal
tp @s @e[type=skeleton,tag=kitpvp.my_puppet,sort=nearest,limit=1]
execute unless entity @e[type=skeleton,tag=kitpvp.my_puppet] run function kitpvp:skill/puppeteer/fail
execute if entity @s[tag=kitpvp.downed] if score @s kitpvp.waitSoul matches 0 run function kitpvp:skill/puppeteer/revive
tag @e[type=skeleton,tag=kitpvp.my_puppet] remove kitpvp.my_puppet
