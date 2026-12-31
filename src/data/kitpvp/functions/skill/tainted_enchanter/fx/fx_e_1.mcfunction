# 老虎机·中密度 1/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.95 0.95 0.95 0.16 11 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.95 0.95 0.95 0.16 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 0.65 0.65 0.65 0.32 14 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 0.65 0.65 0.65 0.32 3 normal
