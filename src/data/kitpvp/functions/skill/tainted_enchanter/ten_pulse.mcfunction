# 十连流水线：每刻递减一拍计时，到 0 就抽一次
scoreboard players remove @s kitpvp.li_ten_tick 1
execute if score @s kitpvp.li_ten_tick matches ..0 run function kitpvp:skill/tainted_enchanter/ten_fire
