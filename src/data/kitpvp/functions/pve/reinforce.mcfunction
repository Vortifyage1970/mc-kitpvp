# 每位领袖独立倒计时。和原职业一样，每轮随机选一位石锄农民带出木锄。
scoreboard players remove @e[tag=kitpvp.arena_leader] kitpvp.game 1
execute as @e[tag=kitpvp.arena_leader,scores={kitpvp.game=..0}] at @s run function kitpvp:pve/recruit_stone
execute if entity @e[tag=kitpvp.arena_stone] run scoreboard players remove #arena_wood kitpvp.game 1
execute if score #arena_wood kitpvp.game matches ..0 as @e[tag=kitpvp.arena_stone,sort=random,limit=1] at @s run function kitpvp:pve/recruit_wood
