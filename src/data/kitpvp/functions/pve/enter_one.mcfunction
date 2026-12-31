scoreboard players operation @s kitpvp.retry = @s kitpvp.kit
scoreboard players operation @s kitpvp.arena_id = #arena_id kitpvp.game
# 单个玩家进场
scoreboard players set @s kitpvp.pve 1
scoreboard players add #pve_top kitpvp.game 1
tag @s add kitpvp.in_pve
tag @s add kitpvp.pve_fighting
advancement grant @s only kitpvp:profile/begin
tag @s remove kitpvp.pve_dead
tag @s remove kitpvp.pve_queued
tag @s remove kitpvp.in_lobby
# 只清掉大厅菜单道具，保留同类职业装备。
clear @s minecraft:carrot_on_a_stick{KitLobbyRod:1b}
clear @s minecraft:stone_sword{KitLobbySword:1b}
tag @s remove kitpvp.ready
tag @s remove kitpvp.ready_pending
tag @s remove kitpvp.spectator

gamemode survival @s
effect clear @s
function kitpvp:player/restore_passives
function kitpvp:pve/bonus_clear
execute if entity @s[tag=kitpvp.bonus_on] if score #bonus_count kitpvp.game matches 1..2 run function kitpvp:pve/bonus_give
effect give @s minecraft:instant_health 1 5 true
effect give @s minecraft:saturation 1 5 true
scoreboard players set @s kitpvp.lives 1
scoreboard players set @s kitpvp.alive 1
function kitpvp:player/invincible

tp @s 995.5 50 994.5 0 0
execute if score @s kitpvp.kit matches 67 at @s run function kitpvp:skill/venus/dog_follow
execute if score @s kitpvp.kit matches 71 at @s run function kitpvp:skill/pluto/enter_map
scoreboard players set @s kitpvp.ft_use 0
scoreboard players set @s kitpvp.ft_power 0
scoreboard players set @s kitpvp.ot_use 0
scoreboard players set @s kitpvp.pp_use 0
scoreboard players set @s kitpvp.np_egg 0
function kitpvp:util/read_owner
execute at @s as @e[tag=kitpvp.owned,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob,distance=..24] if score @s kitpvp.uid0 = #owner kitpvp.uid0 if score @s kitpvp.uid1 = #owner kitpvp.uid1 if score @s kitpvp.uid2 = #owner kitpvp.uid2 if score @s kitpvp.uid3 = #owner kitpvp.uid3 run tag @s add kitpvp.pve_ally
