function kitpvp:pve/clear_shells
kill @e[type=minecraft:bee,tag=kitpvp.frost_drone,tag=kitpvp.frost_pve]
# 收场：清怪、收 HUD、把所有人送回大厅
execute if score #pve kitpvp.game matches 1.. run scoreboard players set #arena_dirty kitpvp.game 1
scoreboard players set #pve kitpvp.game 0
scoreboard players set #pve_timer kitpvp.game 0
scoreboard players set #pve_left kitpvp.game 0
scoreboard players set #pve_top kitpvp.game 0
kill @e[tag=kitpvp.wave_unit,tag=!kitpvp.pve_mob,type=!minecraft:player]
kill @e[type=minecraft:item,nbt={Item:{tag:{KitArenaBonus:1b}}}]
kill @e[tag=kitpvp.pve_mob]
bossbar set kitpvp:pve players
bossbar set kitpvp:pve visible false
execute as @a[tag=kitpvp.in_pve] run function kitpvp:pve/exit_one
execute unless score #arena_dirty kitpvp.game matches 1 run function kitpvp:pve/cleanup_allies
execute if score #arena_dirty kitpvp.game matches 1 in minecraft:overworld run function kitpvp:pve/restore
function kitpvp:pve/release
