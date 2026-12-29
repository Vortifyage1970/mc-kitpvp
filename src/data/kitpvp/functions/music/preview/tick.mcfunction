execute unless score #state kitpvp.game matches 0 run function kitpvp:music/preview/stop
execute unless entity @s[tag=kitpvp.in_lobby] run function kitpvp:music/preview/stop
execute unless entity @s[tag=nbs_winning] unless entity @s[tag=nbs_izanagi] unless entity @s[tag=nbs_inhuman] run function kitpvp:music/preview/stop
