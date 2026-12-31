# 第 3 列停下
playsound minecraft:block.anvil.land master @s ~ ~ ~ 0.8 1.0 1
playsound minecraft:block.bell.use master @s ~ ~ ~ 0.5 0.7 1
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.67 1
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.8 1.33 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.1 1.1 1.1 0.5 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.1 1.1 1.1 0.5 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.1 1.1 1.1 0.4 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.1 1.1 1.1 0.4 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:explosion ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
