advancement revoke @s only kitpvp:player/uranus_hit
execute if score #state kitpvp.game matches 1 if entity @s[tag=kitpvp.selected,tag=!kitpvp.in_pve,tag=!kitpvp.invincible,gamemode=survival,scores={kitpvp.alive=1,kitpvp.frost=40..}] at @s run function kitpvp:skill/uranus/check
