scoreboard players operation @s kitpvp.li_ten_last = @s kitpvp.li_ten_used
execute if score @s kitpvp.li_cd matches ..0 run function kitpvp:skill/tainted_enchanter/ten_draw
execute if score @s kitpvp.li_cd matches 1.. run function kitpvp:skill/tainted_enchanter/clear_eggs
