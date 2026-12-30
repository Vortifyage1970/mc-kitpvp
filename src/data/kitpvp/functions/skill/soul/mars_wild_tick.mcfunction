# 与 skill/mars/wild_tick 同节奏：每 40 刻在巨人处刷一只地球生灵（2 秒）
execute if score @s kitpvp.mars_spawn_cd matches 1.. run scoreboard players remove @s kitpvp.mars_spawn_cd 1
execute if score @s kitpvp.mars_spawn_cd matches ..0 run function kitpvp:skill/soul/mars_wild_spawn
