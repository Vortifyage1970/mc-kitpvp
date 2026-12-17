# 离开试炼场地：释放该场地的 forceload，摘掉 in_trial，剩下的交给 lobby/enter（它清背包、回大厅、发大厅道具）
execute if score @s kitpvp.trial matches 1 run forceload remove 600 0 639 39
execute if score @s kitpvp.trial matches 2 run forceload remove 680 0 719 39
execute if score @s kitpvp.trial matches 3 run forceload remove 600 80 639 119
execute if score @s kitpvp.trial matches 4 run forceload remove 680 80 719 119

tag @s remove kitpvp.in_trial
scoreboard players set @s kitpvp.trial 0
function kitpvp:lobby/enter
