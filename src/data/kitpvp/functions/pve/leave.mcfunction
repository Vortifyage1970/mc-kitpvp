# 退出队列不能把正在参战的玩家留在场内。
execute if entity @s[tag=kitpvp.in_pve] run function kitpvp:pve/exit_one

scoreboard players set @s kitpvp.pve 0
tag @s remove kitpvp.pve_queued
tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"已退出队列。","color":"gray"}]
