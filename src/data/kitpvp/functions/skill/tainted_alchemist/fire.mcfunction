# 按上一刻手持的药剂分流；投出的那一瓶已被原版消耗，其余两瓶由 fire_* 收走
execute if score @s kitpvp.ta_type_prev matches 1 run function kitpvp:skill/tainted_alchemist/fire_weak
execute if score @s kitpvp.ta_type_prev matches 2 run function kitpvp:skill/tainted_alchemist/fire_slow
execute if score @s kitpvp.ta_type_prev matches 3 run function kitpvp:skill/tainted_alchemist/fire_hurt
