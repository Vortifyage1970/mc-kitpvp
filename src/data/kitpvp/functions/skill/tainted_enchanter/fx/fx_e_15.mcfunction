# 老虎机·中密度 15/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.78 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.6 0.6 0.6 0.29 18 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.6 0.6 0.6 0.29 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 0.9 0.9 0.9 0.28 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 0.9 0.9 0.9 0.28 5 normal
