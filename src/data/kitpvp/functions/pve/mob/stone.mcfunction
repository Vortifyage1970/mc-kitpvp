# 沿用里农夫装备，独立于 PVP 队槽。
execute unless entity @e[tag=kitpvp.arena_stone] run scoreboard players set #arena_wood kitpvp.game 120
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.arena_farmer","kitpvp.arena_stone"],CustomName:'{"text":"农民","color":"yellow"}',CustomNameVisible:0b,PersistenceRequired:1b,CanPickUpLoot:0b,HandItems:[{id:"minecraft:stone_hoe",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:leather_chestplate",Count:1b},{id:"minecraft:player_head",Count:1b}],Health:20f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}]}
