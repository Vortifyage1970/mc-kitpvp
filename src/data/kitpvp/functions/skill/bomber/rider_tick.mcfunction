scoreboard players remove @s kitpvp.bomb_life 1
execute if score @s kitpvp.bomb_life matches 18 on vehicle if entity @s[tag=kitpvp.bomb_track] at @s run function kitpvp:fx/warning
execute if score @s kitpvp.bomb_life matches 6 on vehicle if entity @s[tag=kitpvp.bomb_track] at @s run function kitpvp:fx/warning
