# 退出队列不能把正在参战的玩家留在场内。
execute if entity @s[tag=kitpvp.in_pve] run function kitpvp:pve/exit_one

scoreboard players set @s kitpvp.pve 0
tag @s remove kitpvp.pve_queued
tellraw @s [{"text":"[竞技场 I] ","color":"red","bold":true},{"text":"已离开竞技场队伍。","color":"gray"}]
