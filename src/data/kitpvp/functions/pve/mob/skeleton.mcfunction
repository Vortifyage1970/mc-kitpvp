# 骸骨弓手：远程压制，逼玩家躲柱子
summon minecraft:skeleton ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new"],PersistenceRequired:1b,CanPickUpLoot:0b,HandItems:[{id:"minecraft:bow",Count:1b},{}]}
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
