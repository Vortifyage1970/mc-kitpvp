# 只移除执行者的金星狼。无有效编号时不能沿用上一名玩家的临时值。
execute if score @s kitpvp.vtid matches 1.. run scoreboard players operation #vtid kitpvp.game = @s kitpvp.vtid
execute if score @s kitpvp.vtid matches 1.. as @e[type=minecraft:wolf,tag=kitpvp.venus_dog] if score @s kitpvp.dog_owner = #vtid kitpvp.game run kill @s
