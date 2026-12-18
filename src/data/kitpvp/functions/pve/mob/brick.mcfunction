# 板砖哥：砖块头 + 击退 X 的板砖，近战会把人拍飞
summon minecraft:skeleton ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new"],CustomName:'{"text":"板砖哥","color":"red"}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,HandItems:[{id:"minecraft:brick",Count:1b,tag:{Enchantments:[{id:"minecraft:knockback",lvl:10}]}},{}],ArmorItems:[{},{},{},{id:"minecraft:bricks",Count:1b}]}
effect give @e[tag=kitpvp.pve_new,distance=..2] minecraft:speed infinite 0 true
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
