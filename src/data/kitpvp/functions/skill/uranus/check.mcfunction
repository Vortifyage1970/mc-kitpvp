execute store success score #ice_match kitpvp.game on attacker if entity @s[tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival,scores={kitpvp.kit=73,kitpvp.alive=1}]
execute if entity @s[tag=kitpvp.pve_mob] store success score #ice_match kitpvp.game on attacker if entity @s[tag=kitpvp.ice_source]
execute if score #ice_match kitpvp.game matches 1 run function kitpvp:skill/uranus/break
