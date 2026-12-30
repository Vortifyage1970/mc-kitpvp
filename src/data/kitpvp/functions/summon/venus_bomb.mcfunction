# 自爆模块的苦力怕：Fuse 0 + ignited → 下一 tick 立即爆炸，原地无前摇；mobGriefing 已关，炸不坏地形，只对实体造成正常苦力怕级别的伤害
summon minecraft:creeper ~ ~ ~ {CustomName:'{"text":"舔狗自爆"}',CustomNameVisible:0b,Tags:["kitpvp.blast_new","kitpvp.venus_bomb_creeper"],ignited:1b,Fuse:0s,ExplosionRadius:3b}
execute if entity @s[tag=kitpvp.pve_ally] run tag @e[type=creeper,tag=kitpvp.blast_new,distance=..1] add kitpvp.pve_ally
tag @e[type=creeper,tag=kitpvp.blast_new,distance=..1] remove kitpvp.blast_new
