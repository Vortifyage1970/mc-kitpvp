# 老虎机·中密度 3/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.67 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 0.99 0.99 0.99 0.21 20 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 0.99 0.99 0.99 0.21 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 0.76 0.76 0.76 0.35 15 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 0.76 0.76 0.76 0.35 3 normal
