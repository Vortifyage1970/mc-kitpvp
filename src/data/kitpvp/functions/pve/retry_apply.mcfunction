execute if entity @s[tag=kitpvp.in_lobby,tag=!kitpvp.in_pve,tag=!kitpvp.in_trial,tag=!kitpvp.ready,tag=!kitpvp.spectator,tag=!kitpvp.pve_queued,gamemode=adventure,scores={kitpvp.retry=1..}] if score #state kitpvp.game matches 0 if score #pve kitpvp.game matches 0 unless score #arena_load kitpvp.game matches 1.. run tag @s add kitpvp.retry_once
execute if entity @s[tag=kitpvp.retry_once] run scoreboard players operation @s kitpvp.kit = @s kitpvp.retry
execute if entity @s[tag=kitpvp.retry_once] run function kitpvp:util/give_kit
execute if entity @s[tag=kitpvp.retry_once] run execute if entity @s[tag=kitpvp.selected,scores={kitpvp.alive=1}] run function kitpvp:pve/enlist
execute if entity @s[tag=kitpvp.retry_once] run execute store result score #retry_size kitpvp.game if entity @a[tag=kitpvp.pve_queued]
execute if entity @s[tag=kitpvp.retry_once] run execute if score #retry_size kitpvp.game matches 1 if entity @s[tag=kitpvp.pve_queued,tag=kitpvp.retry_solo] run function kitpvp:pve/start
execute if entity @s[tag=kitpvp.retry_once] run execute unless score #arena_load kitpvp.game matches 1.. run function kitpvp:pve/menu
tag @s remove kitpvp.retry_once
