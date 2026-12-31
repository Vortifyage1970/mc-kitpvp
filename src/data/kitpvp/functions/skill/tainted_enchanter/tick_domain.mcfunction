# 领域每刻：维持生命恢复 IV 和速度 II，避免反复重置回血间隔（不显示倒计时、不自动抽卡）
scoreboard players remove @s kitpvp.ench_domain_t 1
execute unless predicate kitpvp:domain_regeneration run effect give @s minecraft:regeneration 3 3 true
execute unless predicate kitpvp:domain_speed run effect give @s minecraft:speed 3 1 true
execute if score @s kitpvp.ench_domain_t matches ..0 run function kitpvp:skill/tainted_enchanter/end
