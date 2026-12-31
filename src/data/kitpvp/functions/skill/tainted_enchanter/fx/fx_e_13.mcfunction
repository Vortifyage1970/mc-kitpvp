# 老虎机·中密度 13/20
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.33 1
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 0.87 0.87 0.87 0.26 19 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:soul_fire_flame ~ ~1 ~ 0.87 0.87 0.87 0.26 4 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.98 0.98 0.98 0.27 16 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 0.98 0.98 0.98 0.27 4 normal
