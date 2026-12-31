# 老虎机·中密度 5/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.89 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.72 0.72 0.72 0.35 12 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:cherry_leaves ~ ~1 ~ 0.72 0.72 0.72 0.35 3 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.07 1.07 1.07 0.35 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.07 1.07 1.07 0.35 5 normal
playsound minecraft:entity.parrot.imitate.ghast master @s ~ ~ ~ 0.75 1.2 1
