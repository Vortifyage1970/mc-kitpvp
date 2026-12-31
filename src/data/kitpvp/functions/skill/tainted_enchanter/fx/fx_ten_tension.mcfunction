# 最后一列即将停下
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.6 1.33 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 2.0 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.2 1.2 1.2 0.5 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.2 1.2 1.2 0.5 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.0 1.0 1.0 0.4 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:wax_on ~ ~1 ~ 1.0 1.0 1.0 0.4 2 normal
