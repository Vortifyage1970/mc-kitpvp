# 掷 0..11 决定形态，四种等概率（各 3/12 = 1/4）：0..2 火骷髅 / 3..5 小僵尸 / 6..8 TNT 骷髅 / 9..11 盾僵尸
# 7 次 1in2 拼出 0..127 再对 12 取模，误差可忽略；不用 4 次是因为 16 取模 12 会偏斜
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

execute if score @s kitpvp.rng matches 0..2 run function kitpvp:skill/chaos_arsonist/summon_skeleton_fire
execute if score @s kitpvp.rng matches 3..5 run function kitpvp:skill/chaos_arsonist/summon_zombie_baby
execute if score @s kitpvp.rng matches 6..8 run function kitpvp:skill/chaos_arsonist/summon_skeleton_tnt
execute if score @s kitpvp.rng matches 9..11 run function kitpvp:skill/chaos_arsonist/summon_zombie_shield

# 归属：把刚召出的这只暴徒拉进主人的队（不然它会回头打主人）
function kitpvp:skill/chaos_arsonist/link
