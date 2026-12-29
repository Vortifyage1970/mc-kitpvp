summon minecraft:skeleton ~ ~ ~ {Tags:["kitpvp.puppet","kitpvp.new_puppet"],CustomName:'{"text":"傀儡"}',CustomNameVisible:1b,Glowing:1b,PersistenceRequired:1b,HandItems:[{id:"minecraft:stone_sword",Count:1b},{}],HandDropChances:[0f,0f],ArmorItems:[{id:"minecraft:leather_boots",Count:1b},{id:"minecraft:chainmail_leggings",Count:1b},{id:"minecraft:chainmail_chestplate",Count:1b},{id:"minecraft:leather_helmet",Count:1b,tag:{Unbreakable:1b}}],ArmorDropChances:[0f,0f,0f,0f]}
scoreboard players operation @e[type=skeleton,tag=kitpvp.new_puppet,limit=1] kitpvp.bond = @s kitpvp.bond
execute if score @s kitpvp.boost matches 1 as @e[type=skeleton,tag=kitpvp.new_puppet] run function kitpvp:skill/puppeteer/upgrade
execute if entity @s[type=player] run function kitpvp:util/read_owner
execute if entity @s[type=player] as @e[tag=kitpvp.new_puppet,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob] run function kitpvp:util/bind_owner
tag @e[type=skeleton,tag=kitpvp.new_puppet] remove kitpvp.new_puppet
