# 老虎机·中密度 2/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.59 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.19 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 1.12 1.12 1.12 0.35 20 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 1.12 1.12 1.12 0.35 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 1.13 1.13 1.13 0.32 14 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 1.13 1.13 1.13 0.32 3 normal
playsound minecraft:entity.chicken.ambient master @s ~ ~ ~ 0.75 1.15 1
