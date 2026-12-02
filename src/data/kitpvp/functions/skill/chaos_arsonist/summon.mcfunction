# 掷 0..11 决定形态：0..3 火骷髅 / 4..6 小僵尸 / 7..9 TNT 骷髅 / 10..11 盾僵尸（比例 4:3:3:2）
# 7 次 1in2 拼出 0..127 再对 12 取模，误差可忽略；不用 4 次是因为 16 取模 12 会把 0..3 概率翻倍
scoreboard players set #carson_pool kitpvp.game 12
scoreboard players set @s kitpvp.rng 0
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 1
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 2
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 4
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 8
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 16
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 32
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 64

scoreboard players operation @s kitpvp.rng %= #carson_pool kitpvp.game

execute if score @s kitpvp.rng matches 0..3 run function kitpvp:skill/chaos_arsonist/summon_skeleton_fire
execute if score @s kitpvp.rng matches 4..6 run function kitpvp:skill/chaos_arsonist/summon_zombie_baby
execute if score @s kitpvp.rng matches 7..9 run function kitpvp:skill/chaos_arsonist/summon_skeleton_tnt
execute if score @s kitpvp.rng matches 10..11 run function kitpvp:skill/chaos_arsonist/summon_zombie_shield

# 归属：把刚召出的这只暴徒拉进主人的队（不然它会回头打主人）
function kitpvp:skill/chaos_arsonist/link
