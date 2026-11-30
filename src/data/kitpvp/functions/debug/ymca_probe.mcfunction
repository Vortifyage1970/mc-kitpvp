# 现场诊断：/function kitpvp:debug/ymca_probe
say [YMCA] 诊断开始
execute if entity @e[tag=nbs_ymca] run say [YMCA] 有实体带着 nbs_ymca 标签，说明 play 已生效
execute unless entity @e[tag=nbs_ymca] run say [YMCA] 没有实体带标签：play 没被调用，或召唤物不是 @e 能找到的实体
tellraw @a [{"text":"[YMCA] speed 分数 = ","color":"yellow"},{"score":{"name":"speed","objective":"nbs_ymca"}}]
execute as @e[tag=nbs_ymca,limit=1] at @s run tellraw @a [{"text":"[YMCA] 当前刻 = ","color":"yellow"},{"score":{"name":"@s","objective":"nbs_ymca"}}]
execute as @e[tag=nbs_ymca,limit=1] at @s run tellraw @a[distance=..24] {"text":"[YMCA] 你在播放实体 24 格内，下面这一声铃应该听得见","color":"green"}
execute as @e[tag=nbs_ymca,limit=1] at @s run playsound minecraft:block.note_block.bell master @a[distance=..24] ~ ~1.5 ~ 1 1