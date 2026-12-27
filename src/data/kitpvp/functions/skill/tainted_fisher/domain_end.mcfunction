# 最后一名施法者收束后才停雨。
execute unless entity @a[tag=kitpvp.tainted_fisher_domain,scores={kitpvp.tainted_fisher_domain_timer=1..}] run weather clear

tellraw @a [{"text":"◆　","color":"dark_aqua"},{"text":"无量空渔 ","color":"gray","bold":true},{"text":"已收束","color":"dark_aqua","bold":true},{"text":"　◆","color":"dark_aqua"}]
execute as @a at @s run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.6 1.2

tag @s remove kitpvp.tainted_fisher_domain
scoreboard players set @s kitpvp.tainted_fisher_domain_timer 0
effect give @s minecraft:weakness 60 0 true
effect give @s minecraft:slowness 60 1 true
title @s actionbar {"text":"无量空渔已收束：虚弱 I + 缓慢 II 60 秒","color":"gray"}
