scoreboard players set @s kitpvp.np_cd 13
scoreboard players add @s kitpvp.np_hit 1
scoreboard players add @s kitpvp.np_wave 1
execute if score @s kitpvp.np_need matches 1.. run scoreboard players remove @s kitpvp.np_need 1
execute if score @s kitpvp.np_hit matches 3.. run function kitpvp:skill/neptune/lift
execute if score @s kitpvp.np_wave matches 5.. run function kitpvp:skill/neptune/refill
execute if score @s kitpvp.np_need matches 0 unless data entity @s Inventory[{tag:{KitZeroG:1b}}] run function kitpvp:skill/neptune/ready
