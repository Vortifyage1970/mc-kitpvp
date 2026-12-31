# 分模式选一次执行者。PVE 不依赖 PVP 的 #state 或 selected。
execute if entity @a[scores={kitpvp.kit=15}] run function kitpvp:skill/book15/hud
execute if entity @a[scores={kitpvp.kit=99}] run function kitpvp:skill/tainted_enchanter/hud

execute as @a[tag=!kitpvp.in_pve,tag=kitpvp.selected,scores={kitpvp.kit=15,kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/book15/passive
execute as @a[tag=kitpvp.pve_fighting,scores={kitpvp.kit=15,kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/book15/tick

execute if score #state kitpvp.game matches 1 as @a[tag=!kitpvp.in_pve,tag=kitpvp.selected,scores={kitpvp.kit=99,kitpvp.alive=1},tag=!kitpvp.respawn_pending,tag=!kitpvp.spectator] at @s run function kitpvp:skill/tainted_enchanter/player_tick
execute as @a[tag=kitpvp.pve_fighting,scores={kitpvp.kit=99,kitpvp.alive=1},tag=!kitpvp.respawn_pending,tag=!kitpvp.spectator] at @s run function kitpvp:skill/tainted_enchanter/player_tick
