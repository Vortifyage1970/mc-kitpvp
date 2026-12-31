# 老虎机·中密度 10/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.89 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.78 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 0.69 0.69 0.69 0.2 19 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 0.69 0.69 0.69 0.2 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.09 1.09 1.09 0.2 14 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.09 1.09 1.09 0.2 3 normal
