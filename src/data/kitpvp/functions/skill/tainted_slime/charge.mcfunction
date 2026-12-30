# 读取原版跳跃统计，不重置陷阱师使用的计数。
execute if score @s kitpvp.kit matches 31 if score @s kitpvp.trap_jump_used > @s kitpvp.rocket_last run scoreboard players set @s kitpvp.rocket_charge 0
execute if score @s kitpvp.kit matches 31 run scoreboard players operation @s kitpvp.rocket_last = @s kitpvp.trap_jump_used

# 落地先清上次起跳的效果，再恢复当前档位。
execute if entity @s[nbt={OnGround:1b},tag=kitpvp.rocket_air] run function kitpvp:skill/tainted_slime/land
execute if entity @s[nbt={OnGround:1b}] run tag @s remove kitpvp.rocket_air
execute unless entity @s[nbt={OnGround:1b}] run tag @s add kitpvp.rocket_air
# 里史莱姆被击飞时只暂停，其他职业的魂石依然按离地消耗。
execute if entity @s[tag=kitpvp.rocket_air] unless score @s kitpvp.kit matches 31 run scoreboard players set @s kitpvp.rocket_charge 0
execute unless predicate kitpvp:sneaking run scoreboard players set @s kitpvp.rocket_charge 0
execute if entity @s[tag=!kitpvp.rocket_air] if predicate kitpvp:sneaking if score @s kitpvp.rocket_charge matches ..39 run scoreboard players add @s kitpvp.rocket_charge 1
execute if score @s kitpvp.rocket_charge matches ..39 run tag @s remove kitpvp.rocket_full
# 空中不重复播放档位音效，保留起跳时的跳跃提升用于落地减伤。
execute if entity @s[tag=!kitpvp.rocket_air] run function kitpvp:skill/tainted_slime/ground
