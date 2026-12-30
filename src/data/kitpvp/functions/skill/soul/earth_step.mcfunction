# 地球魂石：每 10 刻在标记处召一只（@s = 标记，执行位置 = 标记）
function kitpvp:skill/earth/random

# 把这只生灵放进"主人当时所在的那套队"（编号由 earth_team_id 压好，避免换队把他的召唤物变成敌人）
execute if score @s kitpvp.soul_earth_team matches 1 run team join ghost_1 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 2 run team join ghost_2 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 3 run team join ghost_3 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 4 run team join ghost_4 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 5 run team join ghost_5 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 6 run team join ghost_6 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 7 run team join turret_1 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 8 run team join turret_2 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 9 run team join turret_3 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 10 run team join turret_4 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 11 run team join turret_5 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 12 run team join turret_6 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 13 run team join ttamer_1 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 14 run team join ttamer_2 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 15 run team join ttamer_3 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 16 run team join ttamer_4 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 17 run team join ttamer_5 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 18 run team join ttamer_6 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 19 run team join earth_1 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 20 run team join earth_2 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 21 run team join earth_3 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 22 run team join earth_4 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 23 run team join earth_5 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 24 run team join earth_6 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 25 run team join bomb_1 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 26 run team join bomb_2 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 27 run team join bomb_3 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 28 run team join bomb_4 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 29 run team join bomb_5 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 30 run team join bomb_6 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 31 run team join farmer_1 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 32 run team join farmer_2 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 33 run team join farmer_3 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 34 run team join farmer_4 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 35 run team join farmer_5 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 36 run team join farmer_6 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 37 run team join trap_1 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 38 run team join trap_2 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 39 run team join trap_3 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 40 run team join trap_4 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 41 run team join trap_5 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if score @s kitpvp.soul_earth_team matches 42 run team join trap_6 @e[tag=kitpvp.earth_minion_new,distance=..4]
execute if entity @s[tag=kitpvp.owned] run function kitpvp:util/inherit_owner
execute if entity @s[tag=kitpvp.owned] as @e[tag=kitpvp.earth_minion_new,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob,distance=..4] run function kitpvp:util/bind_owner
tag @e[tag=kitpvp.earth_minion_new,distance=..4] remove kitpvp.earth_minion_new

# 下一只 10 刻后；4 只发完就把标记清掉
scoreboard players set @s kitpvp.earth_cd_a 10
scoreboard players remove @s kitpvp.earth_life 10
execute if score @s kitpvp.earth_life matches ..0 run kill @s
