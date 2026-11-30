# 随机起点出生点：#cur ∈ 1..8，再用 pass 环绕分配（8 个点都有机会，同一局不重复）
scoreboard players set #cur kitpvp.tmp 0
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in8 run scoreboard players set #cur kitpvp.tmp 1
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in7 run scoreboard players set #cur kitpvp.tmp 2
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in6 run scoreboard players set #cur kitpvp.tmp 3
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in5 run scoreboard players set #cur kitpvp.tmp 4
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in4 run scoreboard players set #cur kitpvp.tmp 5
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in3 run scoreboard players set #cur kitpvp.tmp 6
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in2 run scoreboard players set #cur kitpvp.tmp 7
execute if score #cur kitpvp.tmp matches 0 run scoreboard players set #cur kitpvp.tmp 8

# 夹值：随机链万一异常，也保证 #cur ∈ 1..8
execute if score #cur kitpvp.tmp matches ..0 run scoreboard players set #cur kitpvp.tmp 8
execute if score #cur kitpvp.tmp matches 9.. run scoreboard players set #cur kitpvp.tmp 8
function kitpvp:map/mineshaft/pass
function kitpvp:map/mineshaft/pass
function kitpvp:map/mineshaft/pass

# 兜底：>8 人时剩下的按游标轮流领槽（原来是全塞 spawn_1 → 所有人同一个出生点）
execute as @a[tag=kitpvp.selected,tag=!kitpvp.spawn_assigned,tag=!kitpvp.spectator] run function kitpvp:map/mineshaft/spawn_next
