scoreboard players operation #owner kitpvp.game = @s kitpvp.bond
scoreboard players set #bound kitpvp.game 0
execute as @a[tag=kitpvp.downed] if score @s kitpvp.bond = #owner kitpvp.game run scoreboard players set #bound kitpvp.game 1
execute if score #bound kitpvp.game matches 0 run kill @s
execute unless entity @a[gamemode=survival,tag=kitpvp.selected,distance=..4,predicate=kitpvp:sneaking] run scoreboard players set @s kitpvp.breach 0
execute if entity @a[gamemode=survival,tag=kitpvp.selected,distance=..4,predicate=kitpvp:sneaking] run scoreboard players add @s kitpvp.breach 1
execute if score @s kitpvp.breach matches 1.. run particle minecraft:soul ~ ~2 ~ 0.3 0.2 0.3 0.01 2
execute if score @s kitpvp.breach matches 40.. run kill @s
