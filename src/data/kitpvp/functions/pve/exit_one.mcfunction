tag @s remove kitpvp.downed
tag @s remove kitpvp.double_soul
scoreboard players set @s kitpvp.waitSoul 0
tag @s remove kitpvp.in_pve
tag @s remove kitpvp.pve_fighting
tag @s remove kitpvp.pve_dead
tag @s remove kitpvp.pve_queued
scoreboard players set @s kitpvp.pve 0
scoreboard players set @s kitpvp.lives 3
function kitpvp:lobby/enter
