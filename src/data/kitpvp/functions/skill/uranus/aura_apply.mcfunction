scoreboard players add @s kitpvp.frost 5
scoreboard players set @s kitpvp.thaw 60
effect give @s minecraft:mining_fatigue 2 2 true
execute if entity @s[type=player] unless score @s kitpvp.ur_sound matches 1.. at @s run playsound minecraft:block.conduit.deactivate master @s ~ ~ ~ 0.8 0.9
execute if entity @s[type=player] unless score @s kitpvp.ur_sound matches 1.. run scoreboard players set @s kitpvp.ur_sound 20
