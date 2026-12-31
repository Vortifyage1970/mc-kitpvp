# 老虎机·中密度 4/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.75 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.18 1.18 1.18 0.17 18 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.18 1.18 1.18 0.17 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.8 0.8 0.8 0.2 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.8 0.8 0.8 0.2 5 normal
