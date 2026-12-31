# 命中被动：饱和 I 读作 2 刻（瞬时型效果的时长单位是刻，不是秒）→ +2 饱食 +4 饱和
effect give @s minecraft:saturation 2 0 true
scoreboard players set @s kitpvp.werewolf_hit_cd 18
execute at @s run particle minecraft:dust 0.86 0.12 0.16 1 ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
