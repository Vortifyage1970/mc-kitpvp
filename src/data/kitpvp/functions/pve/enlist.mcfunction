execute if entity @s[tag=kitpvp.ready] run function kitpvp:lobby/ready_off
tag @s add kitpvp.pve_queued
scoreboard players set @s kitpvp.pve 1
tellraw @a[tag=kitpvp.pve_queued] [{"selector":"@s","color":"gold"},{"text":" 加入了竞技场队伍。","color":"gray"}]
