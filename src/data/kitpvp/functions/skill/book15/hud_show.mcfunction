# 绑定自己的槽（bossbar value 不支持分数，进度靠标题文字表达）
execute if score @s kitpvp.bk_slot matches 1 run bossbar set kitpvp:bk_s1 players @s
execute if score @s kitpvp.bk_slot matches 2 run bossbar set kitpvp:bk_s2 players @s
execute if score @s kitpvp.bk_slot matches 3 run bossbar set kitpvp:bk_s3 players @s
execute if score @s kitpvp.bk_slot matches 4 run bossbar set kitpvp:bk_s4 players @s
execute if score @s kitpvp.bk_slot matches 5 run bossbar set kitpvp:bk_s5 players @s
execute if score @s kitpvp.bk_slot matches 6 run bossbar set kitpvp:bk_s6 players @s
execute if score @s kitpvp.bk_slot matches 7 run bossbar set kitpvp:bk_s7 players @s
execute if score @s kitpvp.bk_slot matches 8 run bossbar set kitpvp:bk_s8 players @s
function kitpvp:skill/book15/name_refresh
