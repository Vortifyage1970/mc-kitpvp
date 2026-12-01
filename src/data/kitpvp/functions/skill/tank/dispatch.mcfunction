# 令牌与魂石共用 iron_golem_spawn_egg，靠实体 tag 分流（名字只用于显示）
scoreboard players operation @s kitpvp.tank_last = @s kitpvp.tank_used
# 魂石分流（先判魂石，再判举盾）
execute at @s if entity @e[type=minecraft:iron_golem,tag=kitpvp.soul_tank_token,distance=..8] run function kitpvp:skill/soul/use_tank
# 举盾令牌：先确认这次真的点出了令牌体，再放技能，最后无论放没放成都把令牌体清掉
tag @s remove kitpvp.tank_tok
execute at @s if entity @e[type=minecraft:iron_golem,tag=kitpvp.tank_token,distance=..8] run tag @s add kitpvp.tank_tok
execute if entity @s[tag=kitpvp.tank_tok] if score @s kitpvp.kit matches 3 run function kitpvp:skill/tank/cast
execute if entity @s[tag=kitpvp.tank_tok] at @s run kill @e[type=minecraft:iron_golem,tag=kitpvp.tank_token,distance=..8]
tag @s remove kitpvp.tank_tok
