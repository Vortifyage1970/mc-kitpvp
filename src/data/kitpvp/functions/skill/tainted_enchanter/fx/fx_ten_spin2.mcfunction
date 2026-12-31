# 滚轮：2 列仍在转
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.55 0.59 1
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.55 0.67 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.35 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.35 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.35 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.0 1.0 1.0 0.35 5 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.0 1.0 1.0 0.35 1 normal
