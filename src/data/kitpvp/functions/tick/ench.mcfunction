# 附魔师 / 里·附魔师 的每刻车道（2026-11-30 移植；原来是塞在 tick/earth 里）
# 只在场上真有这个职业时才跑：hud 那 16/24 条「清空槽位」命令否则每刻白跑
execute if entity @a[scores={kitpvp.kit=15}] run function kitpvp:skill/enchanter/hud
execute if entity @a[scores={kitpvp.kit=99}] run function kitpvp:skill/li_ench/hud

execute as @a[tag=kitpvp.selected,scores={kitpvp.kit=15},tag=!kitpvp.spectator] at @s run function kitpvp:skill/enchanter/book_passive
execute if score #state kitpvp.game matches 1 as @a[tag=kitpvp.selected,scores={kitpvp.kit=15,kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/enchanter/tick

execute if score #state kitpvp.game matches 1 as @a[tag=kitpvp.selected,scores={kitpvp.kit=99,kitpvp.alive=1},tag=!kitpvp.spectator] at @s run function kitpvp:skill/li_ench/player_tick
