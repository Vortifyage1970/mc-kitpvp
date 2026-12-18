# 发射器：发射器头 + 弓，站桩射击
summon minecraft:skeleton ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new"],CustomName:'{"text":"发射器","color":"gray"}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,HandItems:[{id:"minecraft:bow",Count:1b},{}],ArmorItems:[{},{},{},{id:"minecraft:dispenser",Count:1b}]}
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
