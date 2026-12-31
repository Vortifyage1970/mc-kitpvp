# 已有装备只变更外观。领袖紫晶纹，石锄紫袍金边，木锄青袍银边。
tag @s add kitpvp.skin.tainted_farmer.zhaoan
execute if entity @s[tag=kitpvp.tf_leader] run data modify entity @s ArmorItems[2].tag.Trim set value {material:"minecraft:amethyst",pattern:"minecraft:silence"}
execute if entity @s[tag=kitpvp.tf_stone] run data modify entity @s ArmorItems[2].tag set value {display:{color:4727630},Trim:{material:"minecraft:gold",pattern:"minecraft:rib"}}
execute if entity @s[tag=kitpvp.tf_wood] run data modify entity @s ArmorItems[2].tag set value {display:{color:1726036},Trim:{material:"minecraft:iron",pattern:"minecraft:sentry"}}
execute if entity @s[tag=kitpvp.tf_leader] run particle minecraft:totem_of_undying ~ ~1.3 ~ 0.45 0.55 0.45 0.15 16 normal
particle minecraft:dust 0.75 0.31 1 1.1 ~ ~0.7 ~ 0.31 0.34 0.31 0 6 normal
execute if entity @s[tag=kitpvp.tf_leader] run data modify entity @s HandItems[1] set value {id:"minecraft:purple_banner",Count:1b,tag:{BlockEntityTag:{Patterns:[{Pattern:"bs",Color:15},{Pattern:"bo",Color:4},{Pattern:"flo",Color:4}]}}}
execute if entity @s[tag=kitpvp.tf_leader] run data modify entity @s HandDropChances[1] set value 0.0f
