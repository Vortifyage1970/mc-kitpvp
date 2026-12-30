# 大炸弹：与地球召唤物的"大炸弹"同款，0.5 秒后爆炸，半径 2
summon minecraft:creeper ~ ~ ~ {Tags:["kitpvp.bomb","kitpvp.bomb_big"],CustomName:'{"text":"大炸弹","color":"red"}',CustomNameVisible:1b,ignited:1b,Fuse:10s,ExplosionRadius:2b}
execute if entity @s[type=player,tag=kitpvp.pve_fighting] run tag @e[tag=kitpvp.bomb_big,tag=!kitpvp.pve_ally,tag=!kitpvp.wave_unit,distance=..2,sort=nearest,limit=1] add kitpvp.pve_ally
