execute unless score #debug kitpvp.game matches 1 run tellraw @s {"text":"请先开启 debug 模式。","color":"red"}
execute unless score #state kitpvp.game matches 0 run tellraw @s {"text":"对局期间无法进入防爆课。","color":"red"}
execute if score #debug kitpvp.game matches 1 if score #state kitpvp.game matches 0 if entity @s[tag=kitpvp.in_lobby,tag=!kitpvp.in_pve,tag=!kitpvp.selected] run function kitpvp:trial/enter_hall
execute if score #debug kitpvp.game matches 1 if score #state kitpvp.game matches 0 if entity @s[tag=kitpvp.in_trial,scores={kitpvp.trial=7}] run tellraw @s [{"text":"[开始防爆课]","color":"gold","clickEvent":{"action":"run_command","value":"/cover"}},{"text":"  [停止练习]","color":"gray","clickEvent":{"action":"run_command","value":"/cover stop"}}]
execute unless entity @s[tag=kitpvp.in_trial,scores={kitpvp.trial=7}] run tellraw @s {"text":"请在未选职业的主大厅使用，或先进入七号试炼大厅。","color":"gray"}
