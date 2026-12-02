# 首行无条件推进 last
scoreboard players operation @s kitpvp.cal_last = @s kitpvp.cal_used

execute if entity @s[tag=kitpvp.hold_ca_prev] if score @s kitpvp.cd matches 1.. run function kitpvp:skill/chaos_alchemist/clear_splash
execute if entity @s[tag=kitpvp.hold_ca_prev] if score @s kitpvp.cd matches ..0 run function kitpvp:skill/chaos_alchemist/fire
