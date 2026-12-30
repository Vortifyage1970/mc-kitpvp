tag @s remove kitpvp.downed
tag @s remove kitpvp.double_soul
scoreboard players set @s kitpvp.waitSoul 0
# 退出 PVE 队列
scoreboard players set @s kitpvp.pve 0
tag @s remove kitpvp.pve_queued
tag @s remove kitpvp.in_pve
tag @s remove kitpvp.pve_fighting
tag @s remove kitpvp.pve_dead
tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"已退出队列。","color":"gray"}]
