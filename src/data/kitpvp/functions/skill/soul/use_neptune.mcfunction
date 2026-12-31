execute at @s run function kitpvp:fx/soul
scoreboard players operation @s kitpvp.soul_neptune_last = @s kitpvp.soul_neptune_used
effect give @a[tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_trial,gamemode=survival,tag=!kitpvp.in_lobby,tag=!kitpvp.respawn_pending,tag=!kitpvp.pve_dead,scores={kitpvp.alive=1}] minecraft:levitation 20 0 true
execute at @a[tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_trial,gamemode=survival,tag=!kitpvp.in_lobby,tag=!kitpvp.respawn_pending,tag=!kitpvp.pve_dead,scores={kitpvp.alive=1}] run function kitpvp:fx/lift
