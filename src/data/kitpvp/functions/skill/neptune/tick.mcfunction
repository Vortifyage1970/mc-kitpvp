execute if score @s kitpvp.np_cd matches 1.. run scoreboard players remove @s kitpvp.np_cd 1
execute if score @s kitpvp.np_time matches 1.. run function kitpvp:skill/neptune/gun
execute if score @s kitpvp.np_time matches 0 if score @s kitpvp.np_egg matches 1.. if score @s kitpvp.np_need matches 0 run function kitpvp:skill/neptune/cast
scoreboard players set @s kitpvp.np_egg 0
