# 由 tools/gen_trial.py 生成 —— 不要手改。离开时释放该场地的 forceload。
execute if score @s kitpvp.trial matches 1 run forceload remove 600 0 639 39
execute if score @s kitpvp.trial matches 2 run forceload remove 680 0 719 39
execute if score @s kitpvp.trial matches 3 run forceload remove 600 80 639 119
execute if score @s kitpvp.trial matches 4 run forceload remove 680 80 719 119
execute if score @s kitpvp.trial matches 5 run forceload remove 600 160 639 199
execute if score @s kitpvp.trial matches 6 run forceload remove 680 160 719 199
execute if score @s kitpvp.trial matches 7 run forceload remove 600 240 639 279
execute if score @s kitpvp.trial matches 8 run forceload remove 680 240 719 279
execute if score @s kitpvp.trial matches 9 run forceload remove 600 320 639 359
execute if score @s kitpvp.trial matches 10 run forceload remove 680 320 719 359
execute if score @s kitpvp.trial matches 11 run forceload remove 600 400 639 439
execute if score @s kitpvp.trial matches 12 run forceload remove 680 400 719 439
execute if score @s kitpvp.trial matches 13 run forceload remove 600 480 639 519
execute if score @s kitpvp.trial matches 14 run forceload remove 680 480 719 519

tag @s remove kitpvp.in_trial
scoreboard players set @s kitpvp.trial 0
function kitpvp:lobby/enter
