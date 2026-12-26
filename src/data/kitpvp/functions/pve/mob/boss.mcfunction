# 首领：100 血起义领袖，力量 II / 速度 I / 抗性 I，名字标红
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new","kitpvp.arena_leader","kitpvp.arena_farmer","kitpvp.pve_boss"],CustomName:'{"text":"农民起义领袖·首领","color":"red","bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,HandItems:[{id:"minecraft:diamond_hoe",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:diamond_chestplate",Count:1b},{id:"minecraft:player_head",Count:1b}],Health:100f,Attributes:[{Name:"minecraft:generic.max_health",Base:100.0}]}
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:strength infinite 1 true
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:speed infinite 0 true
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:resistance infinite 0 true
execute as @a[tag=kitpvp.in_pve] at @s run playsound minecraft:entity.ravager.roar master @s ~ ~ ~ 1 0.8
tellraw @a [{"text":"[尸潮] ","color":"red","bold":true},{"text":"首领出现了。","color":"gold","bold":true}]
scoreboard players set @e[tag=kitpvp.pve_new,tag=kitpvp.arena_leader] kitpvp.game 240
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
