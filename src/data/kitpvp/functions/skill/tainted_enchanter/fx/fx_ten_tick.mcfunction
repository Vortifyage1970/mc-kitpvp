# 十连实况：每刻来一次
execute if score #fx_ten kitpvp.game matches 1..200 as @a[tag=kitpvp.fx_owner,limit=1] at @s run function kitpvp:skill/tainted_enchanter/fx/fx_ten_a
execute if score #fx_ten kitpvp.game matches 1..200 run schedule function kitpvp:skill/tainted_enchanter/fx/fx_ten_tick 1t replace
execute if score #fx_ten kitpvp.game matches 1..200 run scoreboard players add #fx_ten kitpvp.game 1
execute if score #fx_ten kitpvp.game matches 201.. run scoreboard players set #fx_ten kitpvp.game 0
execute if score #fx_ten kitpvp.game matches 201.. run tag @a remove kitpvp.fx_owner
