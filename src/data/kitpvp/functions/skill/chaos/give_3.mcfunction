execute unless entity @s[tag=kitpvp.skin.chaos.war_craft] run give @s minecraft:bow{ChaosBlade:1b,ChaosId:3b,ChaosUses:3b,ChaosBow:1b,Unbreakable:1b,Damage:379s,display:{Lore:['{"text": "瞬息万变的世界不会容许片刻犹豫。", "color": "dark_purple", "italic": false}','{"text": "拉弓搭箭的那刻，他们曾想过真正属于他们的战场会是这样的吗？", "color": "dark_purple", "italic": false}']}} 1
execute if entity @s[tag=kitpvp.skin.chaos.war_craft] run give @s minecraft:bow{ChaosBlade:1b,ChaosId:3b,ChaosUses:3b,ChaosBow:1b,Unbreakable:1b,Damage:379s,display:{Name:'{"text": "职业战争 · 候风", "color": "gold", "italic": false}',Lore:['{"text": "瞬息万变的世界不会容许片刻犹豫。", "color": "gold", "italic": false}','{"text": "拉弓搭箭的那刻，他们曾想过真正属于他们的战场会是这样的吗？", "color": "gold", "italic": false}']}} 1
scoreboard players set @s kitpvp.chaos_uses 3
tag @s remove kitpvp.chaos_tri
give @s minecraft:arrow 3
