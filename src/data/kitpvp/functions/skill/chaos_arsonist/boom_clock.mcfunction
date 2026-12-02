# 自爆节拍：每刻由 tick/kits_b 在 #carson_boom<=0 时调用
# 场上还有暴徒才点名（随机一只），没有就只重置节拍
execute if entity @e[tag=kitpvp.carson_thug,limit=1] as @e[tag=kitpvp.carson_thug,sort=random,limit=1] at @s run function kitpvp:skill/chaos_arsonist/boom_one

# 下一拍：60 + (0..127 % 61) = 60..120 刻（3-6 秒）
scoreboard players set #carson_roll kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_roll kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_roll kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_roll kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_roll kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_roll kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_roll kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #carson_roll kitpvp.game 64
scoreboard players operation #carson_roll kitpvp.game %= #carson_mod kitpvp.game
scoreboard players operation #carson_boom kitpvp.game = #carson_roll kitpvp.game
scoreboard players add #carson_boom kitpvp.game 60
