# 四星：随机一个魂石
function kitpvp:skill/soul/give
title @s actionbar [{"text":"★★ 随机魂石","color":"aqua"},{"text":"（看背包）","color":"gray"}]
playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.8 1.5
execute at @s run particle minecraft:soul ~ ~1 ~ 0.36 0.32 0.36 0.05 4 normal
