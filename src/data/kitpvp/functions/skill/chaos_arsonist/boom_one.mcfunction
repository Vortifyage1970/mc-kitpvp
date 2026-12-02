# 被点名的暴徒自爆：带 exp 标记的（TNT 骷髅）爆炸半径 2，其余 1；炸完本体消失
execute if entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~ ~ {Fuse:1,ignited:1b,ExplosionRadius:2b,Tags:["kitpvp.carson_boom"]}
execute unless entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~ ~ {Fuse:1,ignited:1b,ExplosionRadius:1b,Tags:["kitpvp.carson_boom"]}
kill @s
