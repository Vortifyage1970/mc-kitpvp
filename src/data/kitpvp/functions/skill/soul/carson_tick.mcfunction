# 纵火狂魂石：1 秒窗口内随机补召（每刻约 25%），窗口最后一刻把剩下的补齐到恰好 5 只
# 补召：每刻 2 位随机数 0..3，命中 0 就召一只
execute if score @s kitpvp.soul_carson_left matches 1.. run scoreboard players set @s kitpvp.tmp 0
execute if score @s kitpvp.soul_carson_left matches 1.. if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.tmp 1
execute if score @s kitpvp.soul_carson_left matches 1.. if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.tmp 2
execute if score @s kitpvp.soul_carson_left matches 1.. if score @s kitpvp.tmp matches 0 run function kitpvp:skill/soul/carson_summon_once
execute if score @s kitpvp.soul_carson_left matches 1.. if score @s kitpvp.tmp matches 0 run scoreboard players remove @s kitpvp.soul_carson_left 1

# 窗口最后一刻补齐（至多 5 次，每次有剩余才补，保证 1 秒内恰好 5 只）
execute if score @s kitpvp.soul_carson_timer matches 1 if score @s kitpvp.soul_carson_left matches 1.. run function kitpvp:skill/soul/carson_dump_one
execute if score @s kitpvp.soul_carson_timer matches 1 if score @s kitpvp.soul_carson_left matches 1.. run function kitpvp:skill/soul/carson_dump_one
execute if score @s kitpvp.soul_carson_timer matches 1 if score @s kitpvp.soul_carson_left matches 1.. run function kitpvp:skill/soul/carson_dump_one
execute if score @s kitpvp.soul_carson_timer matches 1 if score @s kitpvp.soul_carson_left matches 1.. run function kitpvp:skill/soul/carson_dump_one
execute if score @s kitpvp.soul_carson_timer matches 1 if score @s kitpvp.soul_carson_left matches 1.. run function kitpvp:skill/soul/carson_dump_one

# 读秒
execute if score @s kitpvp.soul_carson_timer matches 1.. run scoreboard players remove @s kitpvp.soul_carson_timer 1
execute if score @s kitpvp.soul_carson_timer matches ..0 run function kitpvp:skill/soul/carson_expire
