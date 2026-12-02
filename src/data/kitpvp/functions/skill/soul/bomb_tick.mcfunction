# 炸弹兵魂石：每刻读秒，10 秒（200 刻）到点放第二波
execute if score @s kitpvp.soul_bomb_timer matches 1.. run scoreboard players remove @s kitpvp.soul_bomb_timer 1
execute if score @s kitpvp.soul_bomb_timer matches ..0 run function kitpvp:skill/soul/bomb_delayed
