execute unless predicate kitpvp:sneaking run function kitpvp:skill/fighter/toggle
execute if predicate kitpvp:sneaking if score @s kitpvp.fistBank matches 1.. if score @s kitpvp.empowered matches 0 run function kitpvp:skill/fighter/spend
