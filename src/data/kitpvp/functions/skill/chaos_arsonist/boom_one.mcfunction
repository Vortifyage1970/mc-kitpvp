# 被点名的暴徒自爆：苦力怕生成在暴徒脚下再往下 0.5 格（~ ~-0.5 ~），压低爆炸中心、削伤害
# 不直接 kill：靠爆炸伤害把暴徒自己耗死（允许一只暴徒被多次自爆）；带 exp 标记的（TNT 骷髅）半径 2，其余 1
execute if entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~-0.5 ~ {Fuse:1,ignited:1b,ExplosionRadius:2b,Tags:["kitpvp.carson_boom"]}
execute unless entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~-0.5 ~ {Fuse:1,ignited:1b,ExplosionRadius:1b,Tags:["kitpvp.carson_boom"]}
