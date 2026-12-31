# 老虎机·中密度 7/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.59 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.79 0.79 0.79 0.39 18 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.79 0.79 0.79 0.39 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.13 1.13 1.13 0.24 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.13 1.13 1.13 0.24 2 normal
