# 开始一局 PVE（任何已加入的人都能按）。坐标见 pve/README.md 的场地表
execute if score #pve kitpvp.game matches 1.. run tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"这一局还没结束。","color":"gray"}]
execute if score #pve kitpvp.game matches 1.. run scoreboard players set #pve_ok kitpvp.game 0
execute if score #pve kitpvp.game matches 1.. run function kitpvp:pve/start_abort
execute if score #pve kitpvp.game matches 0 unless entity @a[tag=kitpvp.pve_queued] run tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"还没有人加入队列。先按 [加入尸潮]。","color":"gray"}]
execute if score #pve kitpvp.game matches 0 if entity @a[tag=kitpvp.pve_queued] if score #arena_dirty kitpvp.game matches 1 in minecraft:overworld run function kitpvp:pve/restore
execute if score #pve kitpvp.game matches 0 if entity @a[tag=kitpvp.pve_queued] run function kitpvp:pve/start_go
