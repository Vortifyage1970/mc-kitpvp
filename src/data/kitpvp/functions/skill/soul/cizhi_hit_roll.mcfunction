# 5 个等概率结果，命中 0 时传送。
scoreboard players set #pool_size kitpvp.game 5
function kitpvp:util/random_index
execute if score #rng kitpvp.game matches 0 run function kitpvp:skill/soul/cizhi_pull
