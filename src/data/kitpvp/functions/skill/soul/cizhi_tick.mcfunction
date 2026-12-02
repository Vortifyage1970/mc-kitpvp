# 烛之武魂石：每刻读秒
execute if score @s kitpvp.soul_cizhi_timer matches 1.. run scoreboard players remove @s kitpvp.soul_cizhi_timer 1
execute if score @s kitpvp.soul_cizhi_timer matches ..0 run function kitpvp:skill/soul/cizhi_expire
