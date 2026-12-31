# 爆奖 A：高音琶音 + 烟花
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 2.0 1
playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.8 1.5 1
playsound minecraft:entity.firework_rocket.blast master @s ~ ~ ~ 0.6 1.0 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 1.8 1.8 1.8 0.4 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 1.8 1.8 1.8 0.4 2 normal
