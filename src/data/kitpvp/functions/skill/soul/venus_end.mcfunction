# 20 秒到：原地自爆并死亡（苦力怕无前摇、半径 3）
summon minecraft:creeper ~ ~ ~ {CustomName:'{"text":"舔狗自爆"}',CustomNameVisible:0b,Tags:["kitpvp.blast_new","kitpvp.soul_venus_bomb"],ignited:1b,Fuse:0s,ExplosionRadius:3b}
execute if entity @s[tag=kitpvp.pve_ally] run tag @e[type=creeper,tag=kitpvp.blast_new,distance=..1] add kitpvp.pve_ally
tag @e[type=creeper,tag=kitpvp.blast_new,distance=..1] remove kitpvp.blast_new
particle minecraft:explosion ~ ~ ~ 0.3 0.3 0.3 0 1 normal
playsound minecraft:entity.generic.explode master @a[distance=..24] ~ ~ ~ 0.9 1.1
kill @s
