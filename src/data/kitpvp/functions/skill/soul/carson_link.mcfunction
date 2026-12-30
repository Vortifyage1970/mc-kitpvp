# 落点标记保存了原队伍编号，carson_1..6 在通用编号表外。
scoreboard players operation #steam kitpvp.game = @s kitpvp.soul_earth_team
function kitpvp:util/inherit_owner
execute as @e[tag=kitpvp.carson_thug_new,distance=..4] run function kitpvp:util/bind_owner
execute if score #steam kitpvp.game matches 1.. run tag @e[tag=kitpvp.carson_thug_new,distance=..4] add kitpvp.team_new
execute if score #steam kitpvp.game matches 1.. run function kitpvp:util/team_join
execute if score @s kitpvp.ctid matches 1 run team join carson_1 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 2 run team join carson_2 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 3 run team join carson_3 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 4 run team join carson_4 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 5 run team join carson_5 @e[tag=kitpvp.carson_thug_new,distance=..4]
execute if score @s kitpvp.ctid matches 6 run team join carson_6 @e[tag=kitpvp.carson_thug_new,distance=..4]
tag @e[tag=kitpvp.carson_thug_new,distance=..4] remove kitpvp.carson_thug_new
