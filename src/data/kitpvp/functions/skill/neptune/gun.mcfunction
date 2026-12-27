scoreboard players remove @s kitpvp.np_time 1
execute unless predicate kitpvp:sneaking run scoreboard players set @s kitpvp.np_load 0
execute unless data entity @s SelectedItem{tag:{KitNeptuneGun:1b,Charged:0b}} run scoreboard players set @s kitpvp.np_load 0
execute if predicate kitpvp:sneaking if data entity @s SelectedItem{tag:{KitNeptuneGun:1b,Charged:0b}} run scoreboard players add @s kitpvp.np_load 1
execute if score @s kitpvp.np_load matches 1 run playsound minecraft:item.crossbow.loading_start player @s ~ ~ ~ 1 1
execute if score @s kitpvp.np_load matches 12.. run function kitpvp:skill/neptune/load_gun
title @s actionbar [{"text":"集体失重 ","color":"aqua"},{"score":{"name":"@s","objective":"kitpvp.np_time"}},{"text":" 刻   潜行装填 ","color":"gray"},{"score":{"name":"@s","objective":"kitpvp.np_load"}},{"text":"/12"}]
execute if score @s kitpvp.np_time matches 0 run function kitpvp:skill/neptune/finish
