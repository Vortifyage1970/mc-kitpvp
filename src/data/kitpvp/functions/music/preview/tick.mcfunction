execute unless score #state kitpvp.game matches 0 run function kitpvp:music/preview/stop
execute unless entity @s[tag=kitpvp.in_lobby] run function kitpvp:music/preview/stop
execute unless entity @s[tag=nbs_winning] unless entity @s[tag=nbs_izanagi] unless entity @s[tag=nbs_inhuman] unless entity @s[tag=nbs_HanaB_xe1s] unless entity @s[tag=nbs_badap_ekf1] unless entity @s[tag=nbs_blade_h53x] run function kitpvp:music/preview/stop
