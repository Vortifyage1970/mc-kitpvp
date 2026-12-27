advancement revoke @s only kitpvp:player/neptune_hit
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival,scores={kitpvp.kit=72,kitpvp.alive=1,kitpvp.np_cd=0}] if score #state kitpvp.game matches 1 at @s run function kitpvp:skill/neptune/strike
execute if entity @s[tag=kitpvp.pve_fighting,scores={kitpvp.kit=72,kitpvp.alive=1,kitpvp.np_cd=0}] at @s run function kitpvp:skill/neptune/strike
