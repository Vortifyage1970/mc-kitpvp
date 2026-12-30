# 首行推进快照，漏写会每刻重复触发
scoreboard players operation @s kitpvp.soul_farm_last = @s kitpvp.soul_farm_used

execute at @s at @e[type=zombie_villager,tag=kitpvp.soul_farm_token,distance=..16,sort=nearest,limit=1] run function kitpvp:skill/soul/farm_place
