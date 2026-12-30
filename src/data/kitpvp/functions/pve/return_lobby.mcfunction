tag @s remove kitpvp.pve_exit_pending
function kitpvp:util/clear_player
scoreboard players set @s kitpvp.waitSoul 0
scoreboard players set @s kitpvp.souls 0
scoreboard players set @s kitpvp.boost 0
scoreboard players set @s kitpvp.pp_use 0
scoreboard players set @s kitpvp.ft_use 0
scoreboard players set @s kitpvp.ft_power 0
scoreboard players set @s kitpvp.stance 0
scoreboard players set @s kitpvp.fist 0
scoreboard players set @s kitpvp.growth 0
scoreboard players set @s kitpvp.blows 0
scoreboard players set @s kitpvp.fistBank 0
scoreboard players set @s kitpvp.empowered 0
scoreboard players set @s kitpvp.momentum 0
scoreboard players set @s kitpvp.wolves 0
scoreboard players set @s kitpvp.ot_use 0
scoreboard players set @s kitpvp.ot_hit 0
scoreboard players set @s kitpvp.ot_hurt 0
scoreboard players set @s kitpvp.ot_kill 0
scoreboard players set @s kitpvp.np_cd 0
scoreboard players set @s kitpvp.np_hit 0
scoreboard players set @s kitpvp.np_wave 0
scoreboard players set @s kitpvp.np_need 0
scoreboard players set @s kitpvp.np_time 0
scoreboard players set @s kitpvp.np_egg 0
scoreboard players set @s kitpvp.ur_snow 0
scoreboard players set @s kitpvp.ur_bee 0
team leave @s
function kitpvp:lobby/enter
