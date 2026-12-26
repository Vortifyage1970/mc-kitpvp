summon minecraft:cow ~ ~ ~ {Tags:["kitpvp.charge_cow","kitpvp.new_cow"],PersistenceRequired:1b,ArmorItems:[{},{},{},{id:"minecraft:leather_helmet",Count:1b,tag:{Enchantments:[{id:"minecraft:thorns",lvl:12s}]}}],ArmorDropChances:[0f,0f,0f,0f]}
scoreboard players operation @e[type=cow,tag=kitpvp.new_cow,limit=1] kitpvp.bond = @s kitpvp.bond
tag @e[type=cow,tag=kitpvp.new_cow] remove kitpvp.new_cow
scoreboard players set @s kitpvp.blows 0
