# 老虎机·中密度 17/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.19 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.19 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.38 20 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.0 1.0 1.0 0.38 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 1.17 1.17 1.17 0.43 19 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 1.17 1.17 1.17 0.43 4 normal
playsound minecraft:entity.goat.ambient master @s ~ ~ ~ 0.75 0.95 1
