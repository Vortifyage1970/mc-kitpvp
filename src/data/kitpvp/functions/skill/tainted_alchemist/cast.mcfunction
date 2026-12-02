# 首行无条件推进 last：投出的可能是别人给的喷溅药水，也必须消费掉这次投掷
scoreboard players operation @s kitpvp.tal_last = @s kitpvp.tal_used

execute if entity @s[tag=kitpvp.hold_ta_prev] if score @s kitpvp.cd matches 1.. run function kitpvp:skill/tainted_alchemist/clear_splash
execute if entity @s[tag=kitpvp.hold_ta_prev] if score @s kitpvp.cd matches ..0 run function kitpvp:skill/tainted_alchemist/fire
