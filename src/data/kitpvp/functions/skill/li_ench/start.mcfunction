# 坐杀博徒：60 秒（1200 刻）；生命恢复 IV + 20 点伤害吸收（60 秒）；每 1 秒抽一次并 -3 血
scoreboard players set @s kitpvp.ench_domain_t 1200
scoreboard players set @s kitpvp.ench_domain_cd 1200
scoreboard players set @s kitpvp.li_dom_pull 20
tag @s add kitpvp.ench_domain
effect give @s minecraft:regeneration 1200 3 true
effect give @s minecraft:absorption 1200 4 true
tellraw @a [{"text":"◤　","color":"light_purple"},{"text":"领域展开 ・ 坐杀博徒","color":"white","bold":true},{"text":"　◢","color":"light_purple"}]
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.0
particle minecraft:end_rod ~ ~1 ~ 1.4 1.4 1.4 0.05 28
title @s actionbar {"text":"坐杀博徒：60 秒，每秒抽一次并 -3 血","color":"light_purple"}
