# 老虎机·中密度 8/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.67 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.65 1.33 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 0.85 0.85 0.85 0.2 12 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 0.85 0.85 0.85 0.2 3 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.03 1.03 1.03 0.18 11 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.03 1.03 1.03 0.18 2 normal
playsound minecraft:entity.cat.ambient master @s ~ ~ ~ 0.75 1.05 1
