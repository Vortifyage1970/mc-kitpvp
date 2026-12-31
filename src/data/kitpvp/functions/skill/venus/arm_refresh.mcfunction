# 每刻重挂 1 秒：到期后自动回落到舔狗自带的速度 I（见 05 §五）
effect give @s minecraft:speed 1 1 true
effect give @s minecraft:strength 1 1 true
effect give @s minecraft:jump_boost 1 4 true
execute if score @s kitpvp.venus_arm_timer matches 399 at @s run particle minecraft:electric_spark ~ ~0.65 ~ 0.36 0.32 0.36 0.05 4 normal
execute if score @s kitpvp.venus_arm_timer matches 300 at @s run particle minecraft:electric_spark ~ ~0.65 ~ 0.36 0.32 0.36 0.05 4 normal
execute if score @s kitpvp.venus_arm_timer matches 200 at @s run particle minecraft:electric_spark ~ ~0.65 ~ 0.36 0.32 0.36 0.05 4 normal
execute if score @s kitpvp.venus_arm_timer matches 100 at @s run particle minecraft:electric_spark ~ ~0.65 ~ 0.36 0.32 0.36 0.05 4 normal
