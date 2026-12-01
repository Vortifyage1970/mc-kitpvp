# 十连蛋被用掉：推进快照、清熊猫；共享冷却好了才抽（冷却中什么都不做，蛋由 clear_eggs 清）
scoreboard players operation @s kitpvp.li_ten_last = @s kitpvp.li_ten_used
execute at @s run kill @e[type=minecraft:panda,distance=..8]
execute if score @s kitpvp.li_cd matches ..0 run function kitpvp:skill/tainted_enchanter/ten_draw
execute if score @s kitpvp.li_cd matches 1.. run function kitpvp:skill/tainted_enchanter/clear_eggs
