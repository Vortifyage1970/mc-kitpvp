# debug 模式（#debug=1）的强制开局：**只统计 / 传送「已准备」的玩家**，可单人。
# 结算由 game/check_winner 的 #debug 闸门挡着，关闭 debug 之前不会判胜。
execute if score #debug kitpvp.game matches 0 run title @s times 5 40 10
execute if score #debug kitpvp.game matches 0 run title @s title {"text":"请先开启 debug 模式","color":"red","bold":true}
execute if score #debug kitpvp.game matches 0 run tellraw @s [{"text":"[debug] 先执行 /function kitpvp:debug/on","color":"red"}]

# 参战名单 = 已准备的人：没准备的人即使早先选过职业也踢出本局（重新选职业即可再参战）
execute if score #debug kitpvp.game matches 1 as @a[tag=kitpvp.selected,tag=!kitpvp.ready] run tag @s remove kitpvp.selected
execute if score #debug kitpvp.game matches 1 as @a[tag=kitpvp.in_lobby,tag=kitpvp.ready,tag=!kitpvp.spectator] run tag @s add kitpvp.selected

# 统计参战人数
execute if score #debug kitpvp.game matches 1 run scoreboard players set #join_count kitpvp.game 0
execute if score #debug kitpvp.game matches 1 as @a[tag=kitpvp.selected,tag=!kitpvp.spectator] run scoreboard players add #join_count kitpvp.game 1
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 0 run tellraw @a [{"text":"[debug] ","color":"light_purple","bold":true},{"text":"没有已准备的玩家：先右键准备钓竿（未选职业会提示去选）","color":"red"}]
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. run tellraw @a [{"text":"[debug] ","color":"light_purple","bold":true},{"text":"强制开局：","color":"white"},{"text":"已准备的玩家","color":"green"},{"text":" 已全部参战","color":"white"}]

# 入局（只对 selected）
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. as @a[tag=kitpvp.selected,tag=!kitpvp.spectator] run tag @s remove kitpvp.spectator
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. as @a[tag=kitpvp.selected] run gamemode survival @s
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. as @a[tag=kitpvp.selected] run scoreboard players set @s kitpvp.lives 3
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. as @a[tag=kitpvp.selected] run scoreboard players set @s kitpvp.alive 1
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. as @a[tag=kitpvp.selected] run function kitpvp:lobby/exit

execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. run scoreboard players set #state kitpvp.game 1
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. as @a[tag=kitpvp.selected] run function kitpvp:player/invincible

execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. run title @a times 5 30 10
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. run title @a title {"text":"[debug] 开局","color":"light_purple","bold":true}
execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. run title @a subtitle {"text":"只传送已准备的玩家","color":"gray"}

execute if score #debug kitpvp.game matches 1 if score #join_count kitpvp.game matches 1.. run function kitpvp:game/start_impl
