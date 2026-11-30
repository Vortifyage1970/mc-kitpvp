# @s = 打中汪警卫的那名玩家：撤销进度，再让最近的那只汪警卫退场
advancement revoke @s only kitpvp:player/patrolman_hit
execute at @s as @e[tag=kitpvp.earth_patrolman,distance=..6,limit=1,sort=nearest] run function kitpvp:skill/earth/patrolman_leave
