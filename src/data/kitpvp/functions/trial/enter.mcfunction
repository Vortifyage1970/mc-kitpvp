# 试炼入口总闸（@s = 玩家）。#trial 由 trial/enter_* 先写好（1..14，见 debug/trial 菜单）
# ⚠ 同一张场景里已经有别人时不能进：place 会 fill air 把人家脚下的场地整个清掉。
#   所以这里先查一次占位，没人再走 enter_go。
tag @s add kitpvp.trial_self
scoreboard players set #tbusy kitpvp.game 0
execute as @a[tag=kitpvp.in_trial,tag=!kitpvp.trial_self] if score @s kitpvp.trial = #trial kitpvp.game run scoreboard players set #tbusy kitpvp.game 1
tag @s remove kitpvp.trial_self

execute if score #tbusy kitpvp.game matches 0 run function kitpvp:trial/enter_go
execute if score #tbusy kitpvp.game matches 1 run tellraw @s [{"text":"[试炼] ","color":"red","bold":true},{"text":"这张场景里已经有别的玩家了，换一张或等他离开。","color":"gray"}]
