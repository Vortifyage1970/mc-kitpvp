# 一次性只读探针：逐项 if data，用 tellraw 打结果（地图关了 sendCommandFeedback，data get 的回显看不到）
execute if data entity @s SelectedItem run tellraw @s {"text":"[探针] SelectedItem 能读：是","color":"green"}
execute unless data entity @s SelectedItem run tellraw @s {"text":"[探针] SelectedItem 能读：否","color":"red"}
execute if data entity @s Inventory[{Slot:-106b}]{id:"minecraft:golden_sword"} run tellraw @s {"text":"[探针] 主手是金剑：是","color":"green"}
execute unless data entity @s Inventory[{Slot:-106b}]{id:"minecraft:golden_sword"} run tellraw @s {"text":"[探针] 主手是金剑：否","color":"red"}
execute if data entity @s Inventory[{Slot:-106b}] run tellraw @s {"text":"[探针] Inventory 能读：是","color":"green"}
execute unless data entity @s Inventory[{Slot:-106b}] run tellraw @s {"text":"[探针] Inventory 能读：否","color":"red"}
execute if data entity @s Inventory[{Slot:-106b}].tag.display run tellraw @s {"text":"[探针] 金剑有 display：是","color":"green"}
execute unless data entity @s Inventory[{Slot:-106b}].tag.display run tellraw @s {"text":"[探针] 金剑有 display：否","color":"red"}
execute if data entity @s Inventory[{Slot:-106b}].tag.display.Lore run tellraw @s {"text":"[探针] 金剑有 Lore：是","color":"green"}
execute unless data entity @s Inventory[{Slot:-106b}].tag.display.Lore run tellraw @s {"text":"[探针] 金剑有 Lore：否","color":"red"}
execute if data entity @s Inventory[{Slot:-106b}].tag.display.Lore[0] run tellraw @s {"text":"[探针] Lore 第 1 行：是","color":"green"}
execute unless data entity @s Inventory[{Slot:-106b}].tag.display.Lore[0] run tellraw @s {"text":"[探针] Lore 第 1 行：否","color":"red"}
execute if data entity @s Inventory[{Slot:-106b}].tag.display.Lore[1] run tellraw @s {"text":"[探针] Lore 第 2 行（不该有）：是","color":"green"}
execute unless data entity @s Inventory[{Slot:-106b}].tag.display.Lore[1] run tellraw @s {"text":"[探针] Lore 第 2 行（不该有）：否","color":"red"}
execute if data entity @s Inventory[{Slot:-106b}].tag.Enchantments[5] run tellraw @s {"text":"[探针] 手上附魔条数 5：是","color":"green"}
execute unless data entity @s Inventory[{Slot:-106b}].tag.Enchantments[5] run tellraw @s {"text":"[探针] 手上附魔条数 5：否","color":"red"}
