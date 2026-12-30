scoreboard players operation @s kitpvp.soul_uranus_last = @s kitpvp.soul_uranus_used
execute as @a[tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_trial,gamemode=survival,tag=!kitpvp.in_lobby,tag=!kitpvp.respawn_pending,tag=!kitpvp.pve_dead,scores={kitpvp.alive=1}] at @s run function kitpvp:skill/soul/uranus_spawn
