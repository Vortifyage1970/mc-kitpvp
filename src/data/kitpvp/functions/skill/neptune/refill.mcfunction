scoreboard players set @s kitpvp.np_wave 0
execute store result score @s kitpvp.np_count run clear @s minecraft:snowball{KitRiptide:1b} 0
execute if score @s kitpvp.np_count matches ..2 run give @s minecraft:snowball{KitRiptide:1b,display:{Name:'{"text":"裂潮","color":"aqua","italic":false}'}}
