execute if score @s kitpvp.waitSoul matches 0 run function kitpvp:skill/puppeteer/start
scoreboard players operation #owner kitpvp.game = @s kitpvp.bond
execute as @e[type=skeleton,tag=kitpvp.puppet] if score @s kitpvp.bond = #owner kitpvp.game run tag @s add kitpvp.my_puppet
scoreboard players remove @s kitpvp.waitSoul 1
title @s actionbar [{"text":"守魂剩余 ","color":"aqua"},{"score":{"name":"@s","objective":"kitpvp.waitSoul"}},{"text":" 刻"}]
tp @s @e[type=skeleton,tag=kitpvp.my_puppet,sort=nearest,limit=1]
execute unless entity @e[type=skeleton,tag=kitpvp.my_puppet] run function kitpvp:skill/puppeteer/fail
execute if entity @s[tag=kitpvp.downed] if score @s kitpvp.waitSoul matches 0 run function kitpvp:skill/puppeteer/revive
tag @e[type=skeleton,tag=kitpvp.my_puppet] remove kitpvp.my_puppet
