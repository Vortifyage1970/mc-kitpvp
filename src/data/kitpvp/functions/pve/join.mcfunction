# 加入 PVE 队列（在大厅里执行）。真正开打由 pve/start 触发
execute if score #pve kitpvp.game matches 1.. run tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"已经开打了，等这一局结束。","color":"gray"}]
execute if score #pve kitpvp.game matches 1.. run tag @s remove kitpvp.pve_queued
execute if score #pve kitpvp.game matches 0 run scoreboard players set @s kitpvp.pve 1
execute if score #pve kitpvp.game matches 0 run tag @s add kitpvp.pve_queued
execute if score #pve kitpvp.game matches 0 run tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"已加入。选好职业后由队长执行 ","color":"gray"},{"text":"/function kitpvp:pve/start","color":"yellow"},{"text":" 开打。","color":"gray"}]
execute if score #pve kitpvp.game matches 0 run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.4
