# Only the original thrower receives a replacement. Keep loaded weapons intact.
execute unless data entity @s Inventory[{id:"minecraft:crossbow",tag:{KitCrossbow:1b}}] run function kitpvp:skill/pirate/give_crossbow
