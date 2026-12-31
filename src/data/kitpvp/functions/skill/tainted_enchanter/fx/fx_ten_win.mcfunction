# 爆奖：每刻都在喷
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.59 1
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:totem_of_undying ~ ~1 ~ 1.2 1.2 1.2 0.9 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:totem_of_undying ~ ~1 ~ 1.2 1.2 1.2 0.9 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 1.6 1.6 1.6 0.4 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:firework ~ ~1 ~ 1.6 1.6 1.6 0.4 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.4 1.4 1.4 0.7 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:crit ~ ~1 ~ 1.4 1.4 1.4 0.7 2 normal
execute unless entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.4 1.4 1.4 0.6 10 normal
execute if entity @s[tag=kitpvp.ench_domain] run particle minecraft:enchant ~ ~1 ~ 1.4 1.4 1.4 0.6 2 normal
execute if score #fx_m kitpvp.game matches 0 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_win_a
execute if score #fx_m kitpvp.game matches 1 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_win_b
