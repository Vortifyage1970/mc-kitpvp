# 老虎机·中密度 11/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.0 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.13 1.13 1.13 0.2 14 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.13 1.13 1.13 0.2 3 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.05 1.05 1.05 0.18 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.05 1.05 1.05 0.18 5 normal
playsound minecraft:entity.allay.ambient_with_item master @s ~ ~ ~ 0.75 1.25 1
