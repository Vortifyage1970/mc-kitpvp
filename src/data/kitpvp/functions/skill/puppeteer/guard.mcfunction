scoreboard players operation #owner kitpvp.game = @s kitpvp.bond
scoreboard players set #bound kitpvp.game 0
execute as @a[tag=kitpvp.downed] if score @s kitpvp.bond = #owner kitpvp.game run scoreboard players set #bound kitpvp.game 1
execute if score #bound kitpvp.game matches 0 run kill @s
