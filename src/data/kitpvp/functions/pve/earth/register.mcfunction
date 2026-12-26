# 本体计入剩余数。坐骑、骑手、死亡守卫与时钟只随局回收。
# 波次由服务器发起，没有玩家 @s。限制集结高度，避免 spreadplayers 把怪传上屋顶。
execute if entity @s[tag=kitpvp.earth_gatherer] at @s run spreadplayers ~ ~ 1 4 under 52 false @e[tag=kitpvp.pve_mob,tag=kitpvp.earth_minion,distance=..50]
tag @s add kitpvp.wave_unit
tag @s remove kitpvp.earth_minion_new
execute if entity @s[tag=kitpvp.earth_minion,tag=!kitpvp.earth_tracker,tag=!kitpvp.earth_hogrider_mount] run tag @s add kitpvp.pve_mob
execute if entity @s[tag=kitpvp.earth_bomb] run tag @s add kitpvp.pve_mob
execute if entity @s[tag=kitpvp.earth_hacker] run scoreboard players add #arena_hackers kitpvp.game 1
execute if entity @s[tag=kitpvp.earth_hogrider_mount] run data merge entity @s {IsImmuneToZombification:1b}
