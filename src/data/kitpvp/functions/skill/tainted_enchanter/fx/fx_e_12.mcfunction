# 老虎机·中密度 12/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.19 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.19 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.13 1.13 1.13 0.38 16 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.13 1.13 1.13 0.38 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 1.09 1.09 1.09 0.27 13 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 1.09 1.09 1.09 0.27 3 normal
