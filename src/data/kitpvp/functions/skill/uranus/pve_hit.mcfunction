advancement revoke @s only kitpvp:player/uranus_pve_hit
execute if entity @s[tag=kitpvp.pve_fighting,scores={kitpvp.kit=73}] at @s run function kitpvp:skill/uranus/find
execute if score #state kitpvp.game matches 1 if entity @s[tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival,scores={kitpvp.kit=73,kitpvp.alive=1}] at @s run function kitpvp:skill/uranus/find
