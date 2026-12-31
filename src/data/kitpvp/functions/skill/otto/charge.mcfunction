execute if score @s kitpvp.momentum matches 159 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：冲刺！"}]
execute if score @s kitpvp.momentum matches 399 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：冲刺！冲刺！冲！"}]
execute if score @s kitpvp.momentum matches ..399 run scoreboard players add @s kitpvp.momentum 1
execute if score @s kitpvp.momentum matches 40..79 run effect give @s minecraft:speed 1 2 true
execute if score @s kitpvp.momentum matches 80..119 run effect give @s minecraft:speed 1 8 true
execute if score @s kitpvp.momentum matches 120..159 run effect give @s minecraft:speed 1 14 true
execute if score @s kitpvp.momentum matches 160..199 run effect give @s minecraft:speed 1 20 true
execute if score @s kitpvp.momentum matches 200..239 run effect give @s minecraft:speed 1 26 true
execute if score @s kitpvp.momentum matches 240..279 run effect give @s minecraft:speed 1 32 true
execute if score @s kitpvp.momentum matches 280..319 run effect give @s minecraft:speed 1 38 true
execute if score @s kitpvp.momentum matches 320..359 run effect give @s minecraft:speed 1 42 true
execute if score @s kitpvp.momentum matches 360..399 run effect give @s minecraft:speed 1 45 true
execute if score @s kitpvp.momentum matches 400.. run effect give @s minecraft:speed 1 47 true
execute if score @s kitpvp.momentum matches 160.. run effect give @s minecraft:weakness 1 0 true
execute if score @s kitpvp.momentum matches 400 run effect give @s minecraft:glowing 1 0 true
execute if score @s kitpvp.momentum matches 160 at @s run particle minecraft:electric_spark ~ ~0.55 ~ 0.36 0.32 0.36 0.05 9 normal
