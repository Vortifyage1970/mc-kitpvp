# 读区块时允许退出或换职业，开场前重新核对。
execute as @a[tag=kitpvp.pve_queued] unless entity @s[tag=kitpvp.in_lobby,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_trial,tag=!kitpvp.in_pve,gamemode=adventure,scores={kitpvp.kit=1..,kitpvp.alive=1}] run function kitpvp:pve/leave
scoreboard players set #arena_load kitpvp.game 0
scoreboard players set #arena_restored kitpvp.game 0
execute if entity @a[tag=kitpvp.pve_queued] run function kitpvp:pve/restore
execute if score #arena_restored kitpvp.game matches 1 run scoreboard players add #arena_id kitpvp.game 1
execute if score #arena_restored kitpvp.game matches 1 run function kitpvp:pve/start_go
execute unless score #arena_restored kitpvp.game matches 1 run function kitpvp:pve/start_abort
