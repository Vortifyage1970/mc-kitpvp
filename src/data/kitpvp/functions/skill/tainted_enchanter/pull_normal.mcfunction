# 非大奖中保留原来的 100/1024 四星概率。魂石会改写 #rng，先保存结果。
scoreboard players add @s kitpvp.li_pity 1
scoreboard players set #pool_size kitpvp.game 1024
function kitpvp:util/random_index
scoreboard players operation #li_r4 kitpvp.game = #rng kitpvp.game
execute if score #li_r4 kitpvp.game matches 0..99 run function kitpvp:skill/tainted_enchanter/pull_four
execute if score #li_r4 kitpvp.game matches 100.. run function kitpvp:skill/tainted_enchanter/pull_charge
