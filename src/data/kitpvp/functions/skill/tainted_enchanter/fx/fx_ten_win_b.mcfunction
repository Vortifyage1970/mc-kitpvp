# 爆奖 B：动物彩蛋 + 闪光
playsound minecraft:entity.parrot.imitate.ghast master @s ~ ~ ~ 0.7 1.2 1
playsound minecraft:entity.goat.ambient master @s ~ ~ ~ 0.7 0.95 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.7 1.0 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:flash ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:end_rod ~ ~1 ~ 0.1 0.1 0.1 0.1 1 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.4 1.4 1.4 0.8 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:electric_spark ~ ~1 ~ 1.4 1.4 1.4 0.8 2 normal
