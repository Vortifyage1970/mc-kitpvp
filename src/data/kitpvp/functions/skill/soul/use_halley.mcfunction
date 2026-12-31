execute at @s run function kitpvp:fx/soul
# 哈雷彗星魂石：20 秒内第 3 / 7 / 13 / 17 / 19 秒各放一次「天堂制造」（所有参战玩家速度 80、1 秒）
scoreboard players operation @s kitpvp.soul_halley_last = @s kitpvp.soul_halley_used

execute at @s run kill @e[type=minecraft:phantom,tag=kitpvp.soul_halley_token,distance=..16,sort=nearest,limit=1]

scoreboard players set @s kitpvp.soul_halley_timer 400
tag @s add kitpvp.soul_halley_active

title @s actionbar {"text":"魂石·天堂制造：20 秒内五度加速全场","color":"gold"}
playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 1 0.8
