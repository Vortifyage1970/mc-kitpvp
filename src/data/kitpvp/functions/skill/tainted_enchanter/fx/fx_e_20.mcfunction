# 老虎机·中密度 20/20
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 0.5 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 0.75 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 1.0 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 1.5 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.95 2.0 1
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1.0 2.0 1
playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.8 1.0 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:totem_of_undying ~ ~1 ~ 1.0 1.0 1.0 0.8 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:totem_of_undying ~ ~1 ~ 1.0 1.0 1.0 0.8 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 1.6 1.6 1.6 0.3 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 1.6 1.6 1.6 0.3 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:flash ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:explosion ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.3 1.3 1.3 0.7 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.3 1.3 1.3 0.7 5 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.3 1.3 1.3 0.6 22 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.3 1.3 1.3 0.6 5 normal
playsound minecraft:entity.firework_rocket.blast master @s ~ ~ ~ 0.55 1.0 1
playsound minecraft:entity.firework_rocket.large_blast master @s ~ ~ ~ 0.55 1.0 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.7 1.0 1
