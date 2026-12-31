function kitpvp:pve/bonus_clear
# 先注销参赛状态。死亡画面期间退出时，重生后再恢复大厅物品与位置。
tag @s remove kitpvp.pve_watch_pending
tag @s remove kitpvp.in_pve
tag @s remove kitpvp.pve_fighting
tag @s remove kitpvp.pve_dead
tag @s remove kitpvp.pve_queued
scoreboard players set @s kitpvp.pve 0
tag @s add kitpvp.pve_exit_pending
execute unless entity @s[nbt={Health:0.0f}] run function kitpvp:pve/return_lobby
