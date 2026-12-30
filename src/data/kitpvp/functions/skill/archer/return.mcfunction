# Only the original thrower receives a replacement. Keep loaded weapons intact.
execute unless data entity @s Inventory[{id:"minecraft:bow",tag:{KitBow:1b}}] run function kitpvp:skill/archer/give_bow
