execute if score #arena_load kitpvp.game matches 1.. in minecraft:overworld if loaded 986 50 986 if loaded 986 50 992 if loaded 986 50 1008 if loaded 992 50 986 if loaded 992 50 992 if loaded 992 50 1008 if loaded 1008 50 986 if loaded 1008 50 992 if loaded 1008 50 1008 run function kitpvp:pve/launch
execute if score #arena_load kitpvp.game matches 1 in minecraft:overworld run function kitpvp:pve/start_abort
execute if score #arena_load kitpvp.game matches 2.. run schedule function kitpvp:pve/wait 1t replace
execute if score #arena_load kitpvp.game matches 2.. run scoreboard players remove #arena_load kitpvp.game 1
