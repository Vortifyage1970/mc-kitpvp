# 被点名的暴徒自爆：苦力怕在暴徒脚下原地生成（~ ~ ~）
# 不直接 kill：靠爆炸伤害把暴徒自己耗死（允许一只暴徒被多次自爆）；带 exp 标记的（TNT 骷髅）半径 2，其余 1
execute if entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~ ~ {CustomName:'{"text":"暴徒自爆"}',CustomNameVisible:0b,Fuse:1,ignited:1b,ExplosionRadius:2b,Tags:["kitpvp.blast_new","kitpvp.carson_boom"]}
execute unless entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~ ~ {CustomName:'{"text":"暴徒自爆"}',CustomNameVisible:0b,Fuse:1,ignited:1b,ExplosionRadius:1b,Tags:["kitpvp.blast_new","kitpvp.carson_boom"]}
execute if entity @s[tag=kitpvp.pve_ally] run tag @e[type=creeper,tag=kitpvp.blast_new,distance=..1] add kitpvp.pve_ally
tag @e[type=creeper,tag=kitpvp.blast_new,distance=..1] remove kitpvp.blast_new
