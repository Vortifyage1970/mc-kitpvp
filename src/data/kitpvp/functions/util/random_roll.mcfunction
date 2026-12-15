scoreboard players set #rng kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 64
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 128
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 256
execute if predicate kitpvp:random/1in2 run scoreboard players add #rng kitpvp.game 512
# 限制命令链长度，连续 16 次落在尾段才用最后一个样本兜底。
scoreboard players remove #draw_left kitpvp.game 1
execute if score #rng kitpvp.game >= #draw_limit kitpvp.game if score #draw_left kitpvp.game matches 1.. run function kitpvp:util/random_roll
