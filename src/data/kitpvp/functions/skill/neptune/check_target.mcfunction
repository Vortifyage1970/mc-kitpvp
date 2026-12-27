execute store success score #np_match kitpvp.game on attacker if entity @s[tag=kitpvp.np_source]
execute if score #np_match kitpvp.game matches 1 run effect give @s minecraft:levitation 1 3 true
execute if score #np_match kitpvp.game matches 1 run particle minecraft:bubble_pop ~ ~1 ~ 0.4 0.5 0.4 0.1 16
