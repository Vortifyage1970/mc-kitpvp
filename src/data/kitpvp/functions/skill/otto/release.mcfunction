execute if score @s kitpvp.momentum matches 160.. run function kitpvp:skill/otto/impact
execute if score @s kitpvp.momentum matches 40.. run effect clear @s minecraft:speed
# 1.12.2 仅停止刷新虚弱，让剩余一秒自然结束。
execute if score @s kitpvp.momentum matches 400 run effect clear @s minecraft:glowing
scoreboard players set @s kitpvp.momentum 0
