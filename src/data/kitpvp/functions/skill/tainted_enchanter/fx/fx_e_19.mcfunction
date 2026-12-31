# 老虎机·中密度 19/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.5 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.81 0.81 0.81 0.3 18 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.81 0.81 0.81 0.3 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.14 1.14 1.14 0.3 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.14 1.14 1.14 0.3 5 normal
playsound minecraft:entity.panda.ambient master @s ~ ~ ~ 0.75 1.1 1
