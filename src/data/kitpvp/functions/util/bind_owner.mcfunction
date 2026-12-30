scoreboard players operation @s kitpvp.uid0 = #owner kitpvp.uid0
scoreboard players operation @s kitpvp.uid1 = #owner kitpvp.uid1
scoreboard players operation @s kitpvp.uid2 = #owner kitpvp.uid2
scoreboard players operation @s kitpvp.uid3 = #owner kitpvp.uid3
tag @s add kitpvp.owned
execute if score #owner_pve kitpvp.game matches 1 unless entity @s[tag=kitpvp.wave_unit] unless entity @s[tag=kitpvp.pve_mob] run tag @s add kitpvp.pve_ally
execute if entity @s[tag=kitpvp.earth_tracker,tag=kitpvp.pve_ally] on vehicle if entity @s[tag=kitpvp.earth_bomb] run tag @s add kitpvp.pve_ally
