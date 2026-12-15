execute unless score #state kitpvp.game matches 0 run tellraw @s {"text":"请先结束本局并等待重置。","color":"yellow"}
execute if score #state kitpvp.game matches 0 run function kitpvp:debug/force_start_checked
