# 强制同步客户端：/data modify 改玩家背包不一定会推槽位更新，对含金剑的那一格做一次自我 replace
execute if data entity @s Inventory[{Slot:0b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.0 from entity @s hotbar.0
execute if data entity @s Inventory[{Slot:1b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.1 from entity @s hotbar.1
execute if data entity @s Inventory[{Slot:2b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.2 from entity @s hotbar.2
execute if data entity @s Inventory[{Slot:3b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.3 from entity @s hotbar.3
execute if data entity @s Inventory[{Slot:4b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.4 from entity @s hotbar.4
execute if data entity @s Inventory[{Slot:5b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.5 from entity @s hotbar.5
execute if data entity @s Inventory[{Slot:6b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.6 from entity @s hotbar.6
execute if data entity @s Inventory[{Slot:7b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.7 from entity @s hotbar.7
execute if data entity @s Inventory[{Slot:8b,id:"minecraft:golden_sword"}] run item replace entity @s hotbar.8 from entity @s hotbar.8
