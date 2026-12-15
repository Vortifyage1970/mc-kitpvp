# 新增里职业时改 #pool_size 并在末尾追加一行映射（见 06 §一）。
# 先按"旧职业"清理一次（理由同 kit/random：随机池先改 kit 分数，clear_player 就看不到旧职业了）
function kitpvp:util/clear_player

scoreboard players set #pool_size kitpvp.game 13

function kitpvp:util/random_index
scoreboard players operation @s kitpvp.rng = #rng kitpvp.game

execute if score @s kitpvp.rng matches 0 run scoreboard players set @s kitpvp.kit 23
execute if score @s kitpvp.rng matches 1 run scoreboard players set @s kitpvp.kit 24
execute if score @s kitpvp.rng matches 2 run scoreboard players set @s kitpvp.kit 25
execute if score @s kitpvp.rng matches 3 run scoreboard players set @s kitpvp.kit 27
execute if score @s kitpvp.rng matches 4 run scoreboard players set @s kitpvp.kit 29
execute if score @s kitpvp.rng matches 5 run scoreboard players set @s kitpvp.kit 28
execute if score @s kitpvp.rng matches 6 run scoreboard players set @s kitpvp.kit 30
execute if score @s kitpvp.rng matches 7 run scoreboard players set @s kitpvp.kit 31
execute if score @s kitpvp.rng matches 8 run scoreboard players set @s kitpvp.kit 32
execute if score @s kitpvp.rng matches 9 run scoreboard players set @s kitpvp.kit 33
execute if score @s kitpvp.rng matches 10 run scoreboard players set @s kitpvp.kit 34
execute if score @s kitpvp.rng matches 11 run scoreboard players set @s kitpvp.kit 35
execute if score @s kitpvp.rng matches 12 run scoreboard players set @s kitpvp.kit 99

function kitpvp:util/give_kit
