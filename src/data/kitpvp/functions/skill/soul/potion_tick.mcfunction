# 药剂师魂石：只读秒（每刻由 tick/kits_f 对带 soul_potion_active 的玩家调用）
execute if score @s kitpvp.soul_potion_timer matches 1.. run scoreboard players remove @s kitpvp.soul_potion_timer 1
execute if score @s kitpvp.soul_potion_timer matches ..0 run function kitpvp:skill/soul/potion_expire
