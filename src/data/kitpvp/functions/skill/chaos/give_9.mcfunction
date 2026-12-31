execute unless entity @s[tag=kitpvp.skin.chaos.war_craft] run give @s minecraft:bow{ChaosBlade:1b,ChaosId:9b,ChaosUses:2b,ChaosBow:1b,Unbreakable:1b,Damage:380s,display:{Lore:['{"text": "权柄。别无所需。", "color": "dark_purple", "italic": false}']},Enchantments:[{id:"minecraft:flame",lvl:1s}]} 1
execute if entity @s[tag=kitpvp.skin.chaos.war_craft] run give @s minecraft:bow{ChaosBlade:1b,ChaosId:9b,ChaosUses:2b,ChaosBow:1b,Unbreakable:1b,Damage:380s,display:{Name:'{"text": "职业战争 · 满月", "color": "gold", "italic": false}',Lore:['{"text": "权柄。别无所需。", "color": "gold", "italic": false}']},Enchantments:[{id:"minecraft:flame",lvl:1s}]} 1
scoreboard players set @s kitpvp.chaos_uses 2
tag @s remove kitpvp.chaos_tri
give @s minecraft:arrow 2
