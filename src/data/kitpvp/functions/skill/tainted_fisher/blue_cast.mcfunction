# 首行推进快照，漏写会每刻连发
scoreboard players operation @s kitpvp.tainted_fisher_blue_last = @s kitpvp.tainted_fisher_blue_used

function kitpvp:skill/tainted_fisher/check_cast
execute if score @s kitpvp.tmp matches 0 run function kitpvp:skill/tainted_fisher/blue_start
