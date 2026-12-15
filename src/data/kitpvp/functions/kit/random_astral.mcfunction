# 新增星象职业时改 #pool_size 并在末尾追加一行映射（见 06 §一）。
# 先按"旧职业"清理一次（理由同 kit/random：随机池先改 kit 分数，clear_player 就看不到旧职业了）
function kitpvp:util/clear_player

scoreboard players set #pool_size kitpvp.game 7

function kitpvp:util/random_index
scoreboard players operation @s kitpvp.rng = #rng kitpvp.game

execute if score @s kitpvp.rng matches 0 run scoreboard players set @s kitpvp.kit 65
execute if score @s kitpvp.rng matches 1 run scoreboard players set @s kitpvp.kit 66
execute if score @s kitpvp.rng matches 2 run scoreboard players set @s kitpvp.kit 67
execute if score @s kitpvp.rng matches 3 run scoreboard players set @s kitpvp.kit 68
execute if score @s kitpvp.rng matches 4 run scoreboard players set @s kitpvp.kit 69
execute if score @s kitpvp.rng matches 5 run scoreboard players set @s kitpvp.kit 70
execute if score @s kitpvp.rng matches 6 run scoreboard players set @s kitpvp.kit 71

function kitpvp:util/give_kit
