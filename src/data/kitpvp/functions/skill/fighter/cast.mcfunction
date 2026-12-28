execute unless predicate kitpvp:sneaking run function kitpvp:skill/fighter/toggle
execute if predicate kitpvp:sneaking if score @s kitpvp.fistBank matches 1.. if score @s kitpvp.empowered matches 0 run function kitpvp:skill/fighter/spend
execute unless data entity @s Inventory[{tag:{KitSkillFighter:1b}}] run give @s minecraft:fox_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"横扫架势 · 潜行我无","italic":false}'},KitSkillFighter:1b}
