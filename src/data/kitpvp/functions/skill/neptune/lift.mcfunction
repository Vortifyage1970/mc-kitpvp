scoreboard players set @s kitpvp.np_hit 0
tag @s add kitpvp.np_source
execute as @e[distance=0.01..6,type=!armor_stand,nbt={HurtTime:10s},tag=!kitpvp.invincible] at @s run function kitpvp:skill/neptune/check_target
tag @s remove kitpvp.np_source
