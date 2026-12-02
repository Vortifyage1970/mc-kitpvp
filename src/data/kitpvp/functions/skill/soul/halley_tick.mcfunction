# 哈雷彗星魂石：每刻读秒；到 3/7/13/17/19 秒（剩余刻 340/260/140/60/20）放一次「天堂制造」
execute if score @s kitpvp.soul_halley_timer matches 1.. run scoreboard players remove @s kitpvp.soul_halley_timer 1

execute if score @s kitpvp.soul_halley_timer matches 340 run function kitpvp:skill/soul/halley_boom
execute if score @s kitpvp.soul_halley_timer matches 260 run function kitpvp:skill/soul/halley_boom
execute if score @s kitpvp.soul_halley_timer matches 140 run function kitpvp:skill/soul/halley_boom
execute if score @s kitpvp.soul_halley_timer matches 60 run function kitpvp:skill/soul/halley_boom
execute if score @s kitpvp.soul_halley_timer matches 20 run function kitpvp:skill/soul/halley_boom

execute if score @s kitpvp.soul_halley_timer matches ..0 run function kitpvp:skill/soul/halley_expire
