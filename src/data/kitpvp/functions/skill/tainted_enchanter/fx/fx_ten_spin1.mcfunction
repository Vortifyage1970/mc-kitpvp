# 滚轮：1 列仍在转
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.6 0.67 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.3 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.35 9 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.35 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.0 1.0 1.0 0.35 6 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.0 1.0 1.0 0.35 1 normal
