# 随机起点出生点：#cur ∈ 1..7，再用 pass 环绕分配（7 个点都有机会，同一局不重复）
scoreboard players set #cur kitpvp.tmp 0
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in7 run scoreboard players set #cur kitpvp.tmp 1
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in6 run scoreboard players set #cur kitpvp.tmp 2
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in5 run scoreboard players set #cur kitpvp.tmp 3
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in4 run scoreboard players set #cur kitpvp.tmp 4
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in3 run scoreboard players set #cur kitpvp.tmp 5
execute if score #cur kitpvp.tmp matches 0 if predicate kitpvp:random/1in2 run scoreboard players set #cur kitpvp.tmp 6
execute if score #cur kitpvp.tmp matches 0 run scoreboard players set #cur kitpvp.tmp 7
execute if score #cur kitpvp.tmp matches ..0 run scoreboard players set #cur kitpvp.tmp 7
execute if score #cur kitpvp.tmp matches 8.. run scoreboard players set #cur kitpvp.tmp 7
function kitpvp:map/duality/pass
function kitpvp:map/duality/pass
execute as @a[tag=kitpvp.selected,tag=!kitpvp.spawn_assigned,tag=!kitpvp.spectator] run function kitpvp:map/duality/spawn_next
