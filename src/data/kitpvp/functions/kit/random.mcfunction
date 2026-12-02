# 1.20.1 无 /random：用 1in2 谓词连掷 7 次拼出 0..127，取模得到池内序号（0..pool_size-1）。
# 序号→真实编号的映射写在末尾（0..46 共 47 个；编号不连续也能进池）
# 新增职业时改 #pool_size 并在末尾追加一行映射。
# 先按"旧职业"做一次离场清理：随机池是先改 kit 分数再发装备（不走 kit/<名> 的 clear_player 前置），
# 不清的话 clear_player 里那些"离开某职业要带走的东西"（金星舔狗 / 冥王星鹦鹉）判断不到旧职业（见 04 §十四）。
function kitpvp:util/clear_player

scoreboard players set #pool_size kitpvp.game 47

scoreboard players set @s kitpvp.rng 0
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 1
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 2
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 4
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 8
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 16
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 32
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 64

scoreboard players operation @s kitpvp.rng %= #pool_size kitpvp.game

execute if score @s kitpvp.rng matches 0 run scoreboard players set @s kitpvp.kit 1
execute if score @s kitpvp.rng matches 1 run scoreboard players set @s kitpvp.kit 2
execute if score @s kitpvp.rng matches 2 run scoreboard players set @s kitpvp.kit 3
execute if score @s kitpvp.rng matches 3 run scoreboard players set @s kitpvp.kit 4
execute if score @s kitpvp.rng matches 4 run scoreboard players set @s kitpvp.kit 5
execute if score @s kitpvp.rng matches 5 run scoreboard players set @s kitpvp.kit 6
execute if score @s kitpvp.rng matches 6 run scoreboard players set @s kitpvp.kit 7
execute if score @s kitpvp.rng matches 7 run scoreboard players set @s kitpvp.kit 8
execute if score @s kitpvp.rng matches 8 run scoreboard players set @s kitpvp.kit 9
execute if score @s kitpvp.rng matches 9 run scoreboard players set @s kitpvp.kit 10
execute if score @s kitpvp.rng matches 10 run scoreboard players set @s kitpvp.kit 11
execute if score @s kitpvp.rng matches 11 run scoreboard players set @s kitpvp.kit 18
execute if score @s kitpvp.rng matches 12 run scoreboard players set @s kitpvp.kit 23
execute if score @s kitpvp.rng matches 13 run scoreboard players set @s kitpvp.kit 24
execute if score @s kitpvp.rng matches 14 run scoreboard players set @s kitpvp.kit 25
execute if score @s kitpvp.rng matches 15 run scoreboard players set @s kitpvp.kit 27
execute if score @s kitpvp.rng matches 16 run scoreboard players set @s kitpvp.kit 29
execute if score @s kitpvp.rng matches 17 run scoreboard players set @s kitpvp.kit 65
execute if score @s kitpvp.rng matches 18 run scoreboard players set @s kitpvp.kit 12
execute if score @s kitpvp.rng matches 19 run scoreboard players set @s kitpvp.kit 28
execute if score @s kitpvp.rng matches 20 run scoreboard players set @s kitpvp.kit 30
execute if score @s kitpvp.rng matches 21 run scoreboard players set @s kitpvp.kit 66
execute if score @s kitpvp.rng matches 22 run scoreboard players set @s kitpvp.kit 67
execute if score @s kitpvp.rng matches 23 run scoreboard players set @s kitpvp.kit 87
execute if score @s kitpvp.rng matches 24 run scoreboard players set @s kitpvp.kit 88
execute if score @s kitpvp.rng matches 25 run scoreboard players set @s kitpvp.kit 68
execute if score @s kitpvp.rng matches 26 run scoreboard players set @s kitpvp.kit 14
execute if score @s kitpvp.rng matches 27 run scoreboard players set @s kitpvp.kit 71
execute if score @s kitpvp.rng matches 28 run scoreboard players set @s kitpvp.kit 31
execute if score @s kitpvp.rng matches 29 run scoreboard players set @s kitpvp.kit 19
execute if score @s kitpvp.rng matches 30 run scoreboard players set @s kitpvp.kit 32
execute if score @s kitpvp.rng matches 31 run scoreboard players set @s kitpvp.kit 45
execute if score @s kitpvp.rng matches 32 run scoreboard players set @s kitpvp.kit 69
execute if score @s kitpvp.rng matches 33 run scoreboard players set @s kitpvp.kit 46
execute if score @s kitpvp.rng matches 34 run scoreboard players set @s kitpvp.kit 70
execute if score @s kitpvp.rng matches 35 run scoreboard players set @s kitpvp.kit 33
execute if score @s kitpvp.rng matches 36 run scoreboard players set @s kitpvp.kit 13
execute if score @s kitpvp.rng matches 37 run scoreboard players set @s kitpvp.kit 34

execute if score @s kitpvp.rng matches 38 run scoreboard players set @s kitpvp.kit 89
execute if score @s kitpvp.rng matches 39 run scoreboard players set @s kitpvp.kit 97
execute if score @s kitpvp.rng matches 40 run scoreboard players set @s kitpvp.kit 77
execute if score @s kitpvp.rng matches 41 run scoreboard players set @s kitpvp.kit 15
execute if score @s kitpvp.rng matches 42 run scoreboard players set @s kitpvp.kit 99
execute if score @s kitpvp.rng matches 43 run scoreboard players set @s kitpvp.kit 35
execute if score @s kitpvp.rng matches 44 run scoreboard players set @s kitpvp.kit 36
execute if score @s kitpvp.rng matches 45 run scoreboard players set @s kitpvp.kit 98
execute if score @s kitpvp.rng matches 46 run scoreboard players set @s kitpvp.kit 37
function kitpvp:util/give_kit
