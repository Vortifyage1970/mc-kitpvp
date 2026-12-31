execute if entity @s[tag=kitpvp.pve_queued] run function kitpvp:pve/leave
# 右键准备钓竿的切换入口：先推进 ready_last，否则每刻切换一次。
# 用 ready_pending 存"切换前"的状态：命令逐条执行，条件读的是当前状态，不夹这层会自我翻转。
scoreboard players operation @s kitpvp.ready_last = @s kitpvp.ready_used

# 未选职业：不进准备状态、不调任何准备函数，只提示并打开大厅面板（选职业 / 选地图都在这）
execute unless score @s kitpvp.kit matches 1.. run tag @s remove kitpvp.ready
execute unless score @s kitpvp.kit matches 1.. run title @s actionbar {"text":"请先选择职业","color":"red"}
execute unless score @s kitpvp.kit matches 1.. run tellraw @s [{"text":"[!] ","color":"red","bold":true},{"text":"你还没有选择职业，无法准备。","color":"gray"}]
execute unless score @s kitpvp.kit matches 1.. run function kitpvp:lobby/menu

# 已选职业：按原逻辑切换准备状态
execute if score @s kitpvp.kit matches 1.. run tag @s remove kitpvp.ready_pending
execute if score @s kitpvp.kit matches 1.. if entity @s[tag=kitpvp.ready] run tag @s add kitpvp.ready_pending
execute if score @s kitpvp.kit matches 1.. if entity @s[tag=kitpvp.ready_pending] run function kitpvp:lobby/ready_off
execute if score @s kitpvp.kit matches 1.. unless entity @s[tag=kitpvp.ready_pending] run function kitpvp:lobby/ready_on
tag @s remove kitpvp.ready_pending
