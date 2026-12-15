# 掷出的结果也算「随机」，重置时把 map 归 0 以便下一局重掷
scoreboard players set #global kitpvp.map_random 1

# 从图池随机选一张，结果写 #global kitpvp.map（1 沙漠 / 3 雪原 / 7 地球 / 9 豪宅 / 10 君士坦丁堡 / 11 多伦多 / 12 海洋 / 13 矿井 / 14 祭坛）
# 竞技场(2)、西安(8) 已移出图池：不参与随机，也不在菜单里
# 祭坛(14) 已加入
# 新增地图时改 #pool_size 并在末尾追加一行映射。
scoreboard players set #pool_size kitpvp.game 9

function kitpvp:util/random_index
execute if score #rng kitpvp.game matches 0 run scoreboard players set #global kitpvp.map 1
execute if score #rng kitpvp.game matches 1 run scoreboard players set #global kitpvp.map 3
execute if score #rng kitpvp.game matches 2 run scoreboard players set #global kitpvp.map 7
execute if score #rng kitpvp.game matches 3 run scoreboard players set #global kitpvp.map 9
execute if score #rng kitpvp.game matches 4 run scoreboard players set #global kitpvp.map 10
execute if score #rng kitpvp.game matches 5 run scoreboard players set #global kitpvp.map 11
execute if score #rng kitpvp.game matches 6 run scoreboard players set #global kitpvp.map 12
execute if score #rng kitpvp.game matches 7 run scoreboard players set #global kitpvp.map 13
execute if score #rng kitpvp.game matches 8 run scoreboard players set #global kitpvp.map 14
