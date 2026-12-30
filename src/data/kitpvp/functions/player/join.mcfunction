scoreboard players set @s kitpvp.frost 0
tag @s remove kitpvp.frozen
scoreboard players set @s kitpvp.thaw 0
# 玩家生命周期起点：由 tick 通过 [tag=!kitpvp.joined] 触发
tag @s add kitpvp.joined

function kitpvp:player/release_hud
scoreboard players set @s kitpvp.kit 0
scoreboard players set @s kitpvp.cd 0
scoreboard players set @s kitpvp.cd2 0
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3
scoreboard players set @s kitpvp.kills 0
scoreboard players set @s kitpvp.deaths 0
scoreboard players set @s kitpvp.inv 0
scoreboard players operation @s kitpvp.death_seen = @s kitpvp.death_detect
scoreboard players set @s kitpvp.item 0
function kitpvp:player/sync_usage
scoreboard players set @s kitpvp.bomb_small_cd 0
scoreboard players set @s kitpvp.bomb_big_cd 0
scoreboard players set @s kitpvp.bomb_fake_cd 0
scoreboard players set @s kitpvp.bomb_track_cd 0
scoreboard players set @s kitpvp.bomb_nuke_cd 0
scoreboard players add @s kitpvp.btid 0
scoreboard players set @s kitpvp.arsonist_ammo 0
scoreboard players set @s kitpvp.soul_next 0
scoreboard players set @s kitpvp.rocket_charge 0
# 传送门配对号：每名玩家一个，只在自己开的门里穿梭
scoreboard players add #tep_pid kitpvp.game 0
execute unless score @s kitpvp.tep_pid matches 1.. run scoreboard players operation @s kitpvp.tep_pid = #tep_pid kitpvp.game
execute unless score @s kitpvp.tep_pid matches 1.. run scoreboard players add #tep_pid kitpvp.game 1
execute if score #tep_pid kitpvp.game matches 65.. run scoreboard players set #tep_pid kitpvp.game 1
scoreboard players set @s kitpvp.tep_cd 0
scoreboard players set @s kitpvp.tep_cd_s 0
tag @s remove kitpvp.soul_ep_active
scoreboard players set @s kitpvp.tep_ready 0
scoreboard players set @s kitpvp.ender_ammo 0
scoreboard players set @s kitpvp.sun_reload 0
scoreboard players set @s kitpvp.li_reload 0
scoreboard players set @s kitpvp.pa_type 0
scoreboard players set @s kitpvp.pa_type_prev 0
scoreboard players set @s kitpvp.pa_drink_type 0
scoreboard players set @s kitpvp.pa_drink_type_prev 0
scoreboard players set @s kitpvp.coldness 0
scoreboard players set @s kitpvp.venus_cd3 0
scoreboard players set @s kitpvp.venus_dog_timer 0
scoreboard players set @s kitpvp.civil_demon_timer 0
tag @s remove kitpvp.civil_demon
tag @s remove kitpvp.hold_cb
tag @s remove kitpvp.hold_cb_prev
scoreboard players add @s kitpvp.vtid 0

function kitpvp:lobby/enter
scoreboard players set @s kitpvp.mars_curse 0
scoreboard players set @s kitpvp.soul_mars_timer 0
scoreboard players set @s kitpvp.tfid 0
scoreboard players set @s kitpvp.burger_charge 0
scoreboard players set @s kitpvp.burger_snd 20
scoreboard players set @s kitpvp.burger_announced 0
scoreboard players set @s kitpvp.cizhi_timer 0
scoreboard players set @s kitpvp.trap_id 0
scoreboard players set @s kitpvp.trap_team 0
scoreboard players set @s kitpvp.trap_hook_cd 0
scoreboard players set @s kitpvp.trap_worm_cd 0
