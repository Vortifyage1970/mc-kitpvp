# 胜者上报：总胜场、毫发无损、绝境翻盘、获胜职业（每个都独立判定）
advancement grant @s only kitpvp:profile/ev/match_win
execute if score @s kitpvp.round_deaths matches 0 run advancement grant @s only kitpvp:profile/ev/flawless_win
execute if entity @s[tag=kitpvp.comeback] run advancement grant @s only kitpvp:profile/ev/comeback_win
function kitpvp:profile/win_kit
