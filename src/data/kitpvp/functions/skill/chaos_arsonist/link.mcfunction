# 召唤物归属：与主人同队，暴徒才不会回头打主人（同 地球 link，见 04 §五）
# 补零：中途加入的玩家没有这个分数，不加这一步 matches 0 永远不成立
scoreboard players add @s kitpvp.ctid 0

# 自己的槽位已被另一名玩家占用（重载 / 中途加入留下的旧编号）就作废重选，避免两人同队互不攻击
scoreboard players operation #cpl kitpvp.game = @s kitpvp.ctid
scoreboard players set #csame kitpvp.game 0
execute if score @s kitpvp.ctid matches 1.. as @a if score @s kitpvp.ctid = #cpl kitpvp.game run scoreboard players add #csame kitpvp.game 1
execute if score #csame kitpvp.game matches 2.. run scoreboard players set @s kitpvp.ctid 0

# 选槽：取 1..6 里第一个没被其他玩家占用的槽位（此刻 @s 的 ctid 还是 0，不会被算成占用者）
execute if score @s kitpvp.ctid matches 0 run scoreboard players set #cslot kitpvp.game 1
execute if score @s kitpvp.ctid matches 0 if entity @a[scores={kitpvp.ctid=1}] run scoreboard players set #cslot kitpvp.game 2
execute if score @s kitpvp.ctid matches 0 if score #cslot kitpvp.game matches 2 if entity @a[scores={kitpvp.ctid=2}] run scoreboard players set #cslot kitpvp.game 3
execute if score @s kitpvp.ctid matches 0 if score #cslot kitpvp.game matches 3 if entity @a[scores={kitpvp.ctid=3}] run scoreboard players set #cslot kitpvp.game 4
execute if score @s kitpvp.ctid matches 0 if score #cslot kitpvp.game matches 4 if entity @a[scores={kitpvp.ctid=4}] run scoreboard players set #cslot kitpvp.game 5
execute if score @s kitpvp.ctid matches 0 if score #cslot kitpvp.game matches 5 if entity @a[scores={kitpvp.ctid=5}] run scoreboard players set #cslot kitpvp.game 6
execute if score @s kitpvp.ctid matches 0 run scoreboard players operation @s kitpvp.ctid = #cslot kitpvp.game

execute if score @s kitpvp.ctid matches 1 run team join carson_1 @s
execute if score @s kitpvp.ctid matches 2 run team join carson_2 @s
execute if score @s kitpvp.ctid matches 3 run team join carson_3 @s
execute if score @s kitpvp.ctid matches 4 run team join carson_4 @s
execute if score @s kitpvp.ctid matches 5 run team join carson_5 @s
execute if score @s kitpvp.ctid matches 6 run team join carson_6 @s

# 只认领这次召唤落在脚下的暴徒（距离以召唤落点为原点），不碰别人的召唤物
execute if score @s kitpvp.ctid matches 1 run team join carson_1 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 2 run team join carson_2 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 3 run team join carson_3 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 4 run team join carson_4 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 5 run team join carson_5 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 6 run team join carson_6 @e[tag=kitpvp.carson_thug_new,distance=..4]

execute if entity @s[type=player] run function kitpvp:util/read_owner
execute if entity @s[type=player] as @e[tag=kitpvp.carson_thug_new,tag=!kitpvp.owned,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob,distance=..4] run function kitpvp:util/bind_owner
tag @e[tag=kitpvp.carson_thug_new] remove kitpvp.carson_thug_new
