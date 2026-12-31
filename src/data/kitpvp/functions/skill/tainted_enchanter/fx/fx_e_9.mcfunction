# 老虎机·中密度 9/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.75 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.65 0.65 0.65 0.33 12 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.65 0.65 0.65 0.33 3 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 1.04 1.04 1.04 0.25 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 1.04 1.04 1.04 0.25 2 normal
