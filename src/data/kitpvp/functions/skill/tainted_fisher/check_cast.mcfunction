# 两枚令牌共享冷却。入口先记录使用次数，再调用此函数，紧接着根据 tmp 判定是否起手。
# tmp = 0 可用，-1 前摇，正数为向上取整的剩余秒数。只在实际使用令牌时计算。
tag @s add kitpvp.tainted_fisher_handout
scoreboard players set @s kitpvp.tmp 0
scoreboard players operation @s kitpvp.tmp > @s kitpvp.cd
scoreboard players operation @s kitpvp.tmp > @s kitpvp.cd2
execute if entity @s[tag=kitpvp.tainted_fisher_cang] run scoreboard players set @s kitpvp.tmp -1
execute if entity @s[tag=kitpvp.tainted_fisher_domain,scores={kitpvp.tainted_fisher_domain_timer=1201..}] run scoreboard players set @s kitpvp.tmp -1
execute if score @s kitpvp.tmp matches -1 run title @s actionbar {"text":"正在施法","color":"aqua"}
execute if score @s kitpvp.tmp matches 1.. run scoreboard players add @s kitpvp.tmp 19
execute if score @s kitpvp.tmp matches 1.. run scoreboard players set #ticks_per_second kitpvp.game 20
execute if score @s kitpvp.tmp matches 1.. run scoreboard players operation @s kitpvp.tmp /= #ticks_per_second kitpvp.game
execute if score @s kitpvp.tmp matches 1.. run title @s actionbar [{"text":"苍与领域共享冷却，剩余 ","color":"aqua"},{"score":{"name":"@s","objective":"kitpvp.tmp"}},{"text":" 秒","color":"aqua"}]
