# 抽卡：基础 0.6%；前 73 抽 0.6%，第 74 抽起每抽 +6%，第 90 抽必出（保底）
# 概率换成 0..1023 的阈值来比（1024 格 ≈ 千分比 × 1.024）
scoreboard players set #li_sixty kitpvp.game 60
scoreboard players set #li_1024 kitpvp.game 1024
scoreboard players set #li_1000 kitpvp.game 1000
scoreboard players set #li_pm kitpvp.game 6
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players operation #li_tmp kitpvp.game = @s kitpvp.li_pity
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players remove #li_tmp kitpvp.game 72
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players operation #li_tmp kitpvp.game *= #li_sixty kitpvp.game
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players operation #li_pm kitpvp.game += #li_tmp kitpvp.game
scoreboard players operation #li_t kitpvp.game = #li_pm kitpvp.game
scoreboard players operation #li_t kitpvp.game *= #li_1024 kitpvp.game
scoreboard players operation #li_t kitpvp.game /= #li_1000 kitpvp.game
execute if score #li_t kitpvp.game matches 1025.. run scoreboard players set #li_t kitpvp.game 1025
# 掷大奖 0..1023
scoreboard players set #li_r kitpvp.game 0
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 1
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 2
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 4
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 8
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 16
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 32
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 64
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 128
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 256
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r kitpvp.game 512
# 掷四星 0..1023
scoreboard players set #li_r4 kitpvp.game 0
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 1
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 2
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 4
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 8
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 16
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 32
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 64
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 128
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 256
execute store success score #li_b kitpvp.game if predicate kitpvp:random/1in2
execute if score #li_b kitpvp.game matches 1 run scoreboard players add #li_r4 kitpvp.game 512
execute if score #li_r kitpvp.game < #li_t kitpvp.game run scoreboard players set @s kitpvp.li_pity 0
execute if score #li_r kitpvp.game < #li_t kitpvp.game run function kitpvp:skill/tainted_enchanter/pull_jackpot
execute unless score #li_r kitpvp.game < #li_t kitpvp.game run scoreboard players add @s kitpvp.li_pity 1
execute unless score #li_r kitpvp.game < #li_t kitpvp.game if score #li_r4 kitpvp.game matches 0..99 run function kitpvp:skill/tainted_enchanter/pull_four
execute unless score #li_r kitpvp.game < #li_t kitpvp.game if score #li_r4 kitpvp.game matches 102.. run function kitpvp:skill/tainted_enchanter/pull_charge
# 抽完刷新保底显示
function kitpvp:skill/tainted_enchanter/hud_refresh
