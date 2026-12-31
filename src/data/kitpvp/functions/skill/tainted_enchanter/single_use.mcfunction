scoreboard players operation @s kitpvp.li_single_last = @s kitpvp.li_single_used
execute if score @s kitpvp.li_cd matches ..0 run function kitpvp:skill/tainted_enchanter/single_draw
execute if score @s kitpvp.li_cd matches 1.. run function kitpvp:skill/tainted_enchanter/clear_eggs
