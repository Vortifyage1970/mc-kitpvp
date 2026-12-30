tag @s add kitpvp.soul_cz_target
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,tag=!kitpvp.in_trial,gamemode=survival,scores={kitpvp.alive=1}] at @s on attacker if entity @s[type=player,tag=kitpvp.soul_cizhi_active,tag=!kitpvp.in_pve,distance=..4] run function kitpvp:skill/soul/cizhi_hit_roll
tag @s remove kitpvp.soul_cz_target
