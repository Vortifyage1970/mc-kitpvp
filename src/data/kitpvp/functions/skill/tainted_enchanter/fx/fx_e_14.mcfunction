# 老虎机·中密度 14/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.5 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 0.94 0.94 0.94 0.32 16 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 0.94 0.94 0.94 0.32 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.25 20 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.25 5 normal
playsound minecraft:entity.fox.screech master @s ~ ~ ~ 0.75 1.1 1
