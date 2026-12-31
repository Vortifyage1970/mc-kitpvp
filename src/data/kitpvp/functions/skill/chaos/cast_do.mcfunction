# 重铸：按 tag 清掉所有混沌武器（不动望远镜 / 牛排），随机发一把，冷却 600 刻
scoreboard players set @s kitpvp.cd 600
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.2
execute if entity @s[tag=kitpvp.skin.chaos.war_craft] at @s run particle minecraft:item minecraft:gold_nugget ~ ~1 ~ 0.36 0.32 0.36 0.1 10 normal
execute unless entity @s[tag=kitpvp.skin.chaos.war_craft] at @s run particle minecraft:item minecraft:iron_nugget ~ ~1 ~ 0.36 0.32 0.36 0.05 7 normal
title @s actionbar {"text":"混沌重铸","color":"dark_purple"}
function kitpvp:skill/chaos/next
execute at @s run particle minecraft:enchanted_hit ~ ~1 ~ 0.36 0.32 0.36 0.05 12 normal
# 望远镜被吃掉了才补（正常不会）
execute unless data entity @s Inventory[{id:"minecraft:spyglass"}] run give @s minecraft:spyglass{ChaosToken:1b,Unbreakable:1b,display:{Name:'{"text":"混沌重铸","color":"dark_purple","italic":false}',}} 1
