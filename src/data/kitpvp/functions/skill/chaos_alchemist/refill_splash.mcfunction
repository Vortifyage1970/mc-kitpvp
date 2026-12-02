execute unless data entity @s Inventory[{tag:{KitChaosPotion:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitChaosPotion:1b}}},distance=..16] run function kitpvp:skill/chaos_alchemist/refill_full

execute unless data entity @s Inventory[{tag:{KitChaosIpecac:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitChaosIpecac:1b}}},distance=..16] run function kitpvp:skill/chaos_alchemist/give_ipecac
execute unless data entity @s Inventory[{tag:{KitChaosRelaxant:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitChaosRelaxant:1b}}},distance=..16] run function kitpvp:skill/chaos_alchemist/give_relaxant
execute unless data entity @s Inventory[{tag:{KitChaosAdrenaline:1b}}] unless entity @e[type=minecraft:item,nbt={Item:{tag:{KitChaosAdrenaline:1b}}},distance=..16] run function kitpvp:skill/chaos_alchemist/give_adrenaline
