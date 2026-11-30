# 十连实况：每刻来一次
execute if score #fx_ten kitpvp.game matches 1..200 at @p run function kitpvp:debug/fx_ten_a
execute if score #fx_ten kitpvp.game matches 1..200 run schedule function kitpvp:debug/fx_ten_tick 1t replace
execute if score #fx_ten kitpvp.game matches 1..200 run scoreboard players add #fx_ten kitpvp.game 1
execute if score #fx_ten kitpvp.game matches 201.. run scoreboard players set #fx_ten kitpvp.game 0
