# revoke 是铁律：不 revoke，下次捡弓不再触发
execute if score @s kitpvp.kit matches 98 run function kitpvp:skill/li_general/refill

execute unless score @s kitpvp.kit matches 98 run function kitpvp:skill/li_general/steal

advancement revoke @s only kitpvp:player/li_general_pickup
