# 暴徒归属：绝不改主人自己的队（见 04 §十五）
# 主人已经在某套队里 → 暴徒并入那套队；主人不在任何队 → 走混沌纵火狂的 carson_N 槽（主人 + 暴徒同队）
function kitpvp:util/team_index
execute if score #steam kitpvp.game matches 1.. run tag @e[tag=kitpvp.carson_thug_new,distance=..4] add kitpvp.team_new
execute if score #steam kitpvp.game matches 1.. run function kitpvp:util/team_join
execute if score #steam kitpvp.game matches 0 run function kitpvp:skill/chaos_arsonist/link
execute if entity @s[type=player] run function kitpvp:util/read_owner
execute if entity @s[type=player] as @e[tag=kitpvp.carson_thug_new,tag=!kitpvp.owned,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob,distance=..4] run function kitpvp:util/bind_owner
tag @e[tag=kitpvp.carson_thug_new] remove kitpvp.carson_thug_new
