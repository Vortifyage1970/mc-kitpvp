# 同一位置可能已有玩家的召唤物。只处理本次随机召唤及其乘客。
tag @e[type=!player,distance=..5] add kitpvp.pre_mars
function kitpvp:skill/earth/random
execute as @e[type=!player,tag=!kitpvp.pre_mars,distance=..5] if entity @s[tag=kitpvp.earth_minion] run tag @s add kitpvp.mars_batch
tag @e[tag=kitpvp.earth_mount,tag=!kitpvp.pre_mars,distance=..5] add kitpvp.mars_batch
tag @e[tag=kitpvp.earth_bomb,tag=!kitpvp.pre_mars,distance=..5] add kitpvp.mars_batch
execute if entity @s[tag=kitpvp.mars_giant] run tag @e[tag=kitpvp.mars_batch,distance=..5] add kitpvp.mars_wild
execute if entity @s[tag=kitpvp.soul_mars_giant] run tag @e[tag=kitpvp.mars_batch,distance=..5] add kitpvp.soul_mars_wild
execute if predicate kitpvp:active_arena run tag @e[tag=kitpvp.mars_batch,tag=!kitpvp.li_pig,distance=..5] add kitpvp.pve_wild
tag @e[tag=kitpvp.mars_batch,distance=..5] remove kitpvp.earth_minion_new
tag @e[tag=kitpvp.mars_batch,distance=..5] remove kitpvp.mars_batch
tag @e[tag=kitpvp.pre_mars,distance=..5] remove kitpvp.pre_mars
