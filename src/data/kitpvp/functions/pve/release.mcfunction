schedule clear kitpvp:pve/wait
scoreboard players set #arena_load kitpvp.game 0
execute if score #arena_chunk0 kitpvp.game matches 1 in minecraft:overworld run forceload remove 986 986
scoreboard players reset #arena_chunk0 kitpvp.game
execute if score #arena_chunk1 kitpvp.game matches 1 in minecraft:overworld run forceload remove 986 992
scoreboard players reset #arena_chunk1 kitpvp.game
execute if score #arena_chunk2 kitpvp.game matches 1 in minecraft:overworld run forceload remove 986 1008
scoreboard players reset #arena_chunk2 kitpvp.game
execute if score #arena_chunk3 kitpvp.game matches 1 in minecraft:overworld run forceload remove 992 986
scoreboard players reset #arena_chunk3 kitpvp.game
execute if score #arena_chunk4 kitpvp.game matches 1 in minecraft:overworld run forceload remove 992 992
scoreboard players reset #arena_chunk4 kitpvp.game
execute if score #arena_chunk5 kitpvp.game matches 1 in minecraft:overworld run forceload remove 992 1008
scoreboard players reset #arena_chunk5 kitpvp.game
execute if score #arena_chunk6 kitpvp.game matches 1 in minecraft:overworld run forceload remove 1008 986
scoreboard players reset #arena_chunk6 kitpvp.game
execute if score #arena_chunk7 kitpvp.game matches 1 in minecraft:overworld run forceload remove 1008 992
scoreboard players reset #arena_chunk7 kitpvp.game
execute if score #arena_chunk8 kitpvp.game matches 1 in minecraft:overworld run forceload remove 1008 1008
scoreboard players reset #arena_chunk8 kitpvp.game
