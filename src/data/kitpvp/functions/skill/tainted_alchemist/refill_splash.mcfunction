# 冷却走完补货。三瓶全空 = 上一套已经用掉；零散丢失也自愈
execute unless data entity @s Inventory[{tag:{KitTaintedPotion:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitTaintedPotion:1b}}},distance=..16] run function kitpvp:skill/tainted_alchemist/refill_full

execute unless data entity @s Inventory[{tag:{KitTaintedWeak:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitTaintedWeak:1b}}},distance=..16] run function kitpvp:skill/tainted_alchemist/give_weak
execute unless data entity @s Inventory[{tag:{KitTaintedSlow:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitTaintedSlow:1b}}},distance=..16] run function kitpvp:skill/tainted_alchemist/give_slow
execute unless data entity @s Inventory[{tag:{KitTaintedHurt:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitTaintedHurt:1b}}},distance=..16] run function kitpvp:skill/tainted_alchemist/give_hurt
