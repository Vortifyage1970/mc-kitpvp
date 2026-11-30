# @s = 打中龙蛋的玩家：撤销进度，把这一下记到最近的那只龙蛋头上
advancement revoke @s only kitpvp:player/dragon_blink
execute at @s as @e[tag=kitpvp.earth_dragonegg,distance=..6,limit=1,sort=nearest] run function kitpvp:skill/earth/dragon_teleport
