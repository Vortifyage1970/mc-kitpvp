# 种下一颗麦种 → 50% 得 1 个小麦（0 或 1，2026-11-15 削弱）
scoreboard players operation @s kitpvp.plant_last = @s kitpvp.plant_used
execute if predicate kitpvp:random/1in2 run give @s minecraft:wheat 1
execute at @s run particle minecraft:item minecraft:wheat ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
