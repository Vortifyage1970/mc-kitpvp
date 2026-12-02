# 被点名的暴徒自爆：爆炸点相对暴徒自身偏移约 1.5 格（不偏移就是在落脚点原地炸，伤害过高）
# 方向每次随机（东南 / 西南 / 东北 / 西北），带 exp 标记的（TNT 骷髅）半径 2，其余 1
scoreboard players set #carson_dir kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_dir kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_dir kitpvp.game 2

execute if score #carson_dir kitpvp.game matches 0 unless entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~1.5 ~0.3 ~ {Fuse:1,ignited:1b,ExplosionRadius:1b,Tags:["kitpvp.carson_boom"]}
execute if score #carson_dir kitpvp.game matches 1 unless entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~-1.5 ~0.3 ~ {Fuse:1,ignited:1b,ExplosionRadius:1b,Tags:["kitpvp.carson_boom"]}
execute if score #carson_dir kitpvp.game matches 2 unless entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~0.3 ~1.5 {Fuse:1,ignited:1b,ExplosionRadius:1b,Tags:["kitpvp.carson_boom"]}
execute if score #carson_dir kitpvp.game matches 3 unless entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~0.3 ~-1.5 {Fuse:1,ignited:1b,ExplosionRadius:1b,Tags:["kitpvp.carson_boom"]}
execute if score #carson_dir kitpvp.game matches 0 if entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~1.5 ~0.3 ~ {Fuse:1,ignited:1b,ExplosionRadius:2b,Tags:["kitpvp.carson_boom"]}
execute if score #carson_dir kitpvp.game matches 1 if entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~-1.5 ~0.3 ~ {Fuse:1,ignited:1b,ExplosionRadius:2b,Tags:["kitpvp.carson_boom"]}
execute if score #carson_dir kitpvp.game matches 2 if entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~0.3 ~1.5 {Fuse:1,ignited:1b,ExplosionRadius:2b,Tags:["kitpvp.carson_boom"]}
execute if score #carson_dir kitpvp.game matches 3 if entity @s[tag=kitpvp.carson_exp] run summon minecraft:creeper ~ ~0.3 ~-1.5 {Fuse:1,ignited:1b,ExplosionRadius:2b,Tags:["kitpvp.carson_boom"]}

kill @s
