# 尸潮：最基础的肉盾，成群压过来
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new"],PersistenceRequired:1b,CanPickUpLoot:0b}
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:speed infinite 0 true
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
