# 大炸弹：0.5 秒引信、半径 2 的瞬爆苦力怕。出场必须给警告，否则等于偷袭
summon minecraft:creeper ~ ~ ~ {Tags:["kitpvp.pve_mob","kitpvp.pve_new","kitpvp.pve_bomb"],ignited:1b,Fuse:10,ExplosionRadius:2b,PersistenceRequired:1b}
execute as @a[tag=kitpvp.in_pve] at @s run playsound minecraft:entity.creeper.primed master @s ~ ~ ~ 1.2 0.8
particle minecraft:flame ~ ~1 ~ 0.6 0.6 0.6 0.02 20 normal
tag @e[tag=kitpvp.pve_new] remove kitpvp.pve_new
