execute if score @s kitpvp.np_cd matches 1.. run scoreboard players remove @s kitpvp.np_cd 1
execute if score @s kitpvp.np_time matches 1.. run function kitpvp:skill/neptune/gun
execute if score @s kitpvp.np_time matches 0 if score @s kitpvp.np_use matches 1.. if score @s kitpvp.np_need matches 0 if data entity @s SelectedItem.tag.KitZeroG run function kitpvp:skill/neptune/cast
scoreboard players set @s kitpvp.np_use 0
execute if score @s kitpvp.np_time matches 0 run title @s actionbar [{"text":"浮空 ","color":"aqua"},{"score":{"name":"@s","objective":"kitpvp.np_hit"}},{"text":"/3   裂潮 ","color":"blue"},{"score":{"name":"@s","objective":"kitpvp.np_wave"}},{"text":"/5   失重还需 ","color":"gold"},{"score":{"name":"@s","objective":"kitpvp.np_need"}},{"text":" 击"}]
