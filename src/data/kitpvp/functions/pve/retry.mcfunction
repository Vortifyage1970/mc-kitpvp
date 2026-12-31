# 使用上次入场的职业，不改变他人排队状态。
execute if entity @s[tag=kitpvp.in_lobby,tag=!kitpvp.in_pve,tag=!kitpvp.in_trial,tag=!kitpvp.ready,tag=!kitpvp.spectator,tag=!kitpvp.pve_queued,gamemode=adventure,scores={kitpvp.retry=1..}] if score #state kitpvp.game matches 0 if score #pve kitpvp.game matches 0 unless score #arena_load kitpvp.game matches 1.. run function kitpvp:pve/retry_apply
