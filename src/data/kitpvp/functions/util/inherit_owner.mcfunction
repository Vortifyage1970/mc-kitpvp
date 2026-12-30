scoreboard players operation #owner kitpvp.uid0 = @s kitpvp.uid0
scoreboard players operation #owner kitpvp.uid1 = @s kitpvp.uid1
scoreboard players operation #owner kitpvp.uid2 = @s kitpvp.uid2
scoreboard players operation #owner kitpvp.uid3 = @s kitpvp.uid3
execute store success score #owner_pve kitpvp.game if entity @s[tag=kitpvp.pve_ally]
