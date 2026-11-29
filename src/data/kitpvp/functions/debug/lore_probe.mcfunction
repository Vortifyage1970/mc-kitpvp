# 一次性探针：把手上那件的 NBT 原样打出来（只读，不修改任何东西）
tellraw @s {"text":"[攻速探针] 以下是你手上那件的原始 NBT","color":"gray"}
data get entity @s Inventory[{Slot:-106b}]
