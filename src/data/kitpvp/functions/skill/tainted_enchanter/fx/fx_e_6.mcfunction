# 老虎机·中密度 6/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.0 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 0.79 0.79 0.79 0.29 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 0.79 0.79 0.79 0.29 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.19 1.19 1.19 0.32 18 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.19 1.19 1.19 0.32 4 normal
