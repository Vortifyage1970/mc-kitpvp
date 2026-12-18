# 可疑草丛：树叶头 + 隐身 + 缓慢，摸到背后才看得见
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new"],CustomName:'{"text":"可疑草丛","color":"dark_green"}',CustomNameVisible:0b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:20.0f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}],ArmorItems:[{},{},{},{id:"minecraft:oak_leaves",Count:1b}]}
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:invisibility infinite 0 true
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:speed infinite 0 true
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
