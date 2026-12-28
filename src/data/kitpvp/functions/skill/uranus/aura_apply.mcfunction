execute unless score @s kitpvp.frost matches 40.. run scoreboard players add @s kitpvp.frost 5
execute unless score @s kitpvp.thaw matches 1.. run scoreboard players set @s kitpvp.thaw 5
effect give @s minecraft:mining_fatigue 2 1 true
execute if entity @s[type=player] unless score @s kitpvp.ur_sound matches 1.. at @s run playsound minecraft:block.conduit.deactivate master @s ~ ~ ~ 0.8 0.9
execute if entity @s[type=player] unless score @s kitpvp.ur_sound matches 1.. run scoreboard players set @s kitpvp.ur_sound 20
