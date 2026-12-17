# 落到当前试炼场地的出生点（按玩家自己的 kitpvp.trial 读，多人各在各的场地也正确）
execute if score @s kitpvp.trial matches 1 run tp @s 619.5 68 6.5 0 0
execute if score @s kitpvp.trial matches 2 run tp @s 699.5 67 19.5 0 0
execute if score @s kitpvp.trial matches 3 run tp @s 619.5 67 99.5 0 0
execute if score @s kitpvp.trial matches 4 run tp @s 699.5 67 110.5 180 0
