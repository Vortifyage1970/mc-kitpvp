# 小首领：20 血起义领袖，常驻力量 II / 速度 I
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new","kitpvp.arena_leader","kitpvp.arena_farmer"],CustomName:'{"text":"农民起义领袖","color":"gold"}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,HandItems:[{id:"minecraft:diamond_hoe",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:diamond_chestplate",Count:1b},{id:"minecraft:player_head",Count:1b}],Health:20f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}]}
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:strength infinite 1 true
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:speed infinite 0 true
scoreboard players set @e[tag=kitpvp.pve_new,tag=kitpvp.arena_leader] kitpvp.game 240
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
