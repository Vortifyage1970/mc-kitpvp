kill @e[type=skeleton,tag=kitpvp.my_puppet]
tag @s remove kitpvp.downed
gamemode survival @s
effect give @s minecraft:instant_health 1 5 true
execute at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.36 0.32 0.36 0.05 16 normal
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.36 0.32 0.36 0.05 14 normal
