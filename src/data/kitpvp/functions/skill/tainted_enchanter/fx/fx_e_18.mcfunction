# 老虎机·中密度 18/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.33 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.33 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.3 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.3 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 1.09 1.09 1.09 0.3 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 1.09 1.09 1.09 0.3 5 normal
