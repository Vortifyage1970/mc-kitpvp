# 十连：开一条「0.8 秒一拍、共 10 拍」的流水线（每拍 -2.5 血、单独抽一次，结果逐条显示）
scoreboard players set @s kitpvp.li_cd 200
scoreboard players set @s kitpvp.li_ten_left 10
execute at @s run function kitpvp:skill/tainted_enchanter/fx/li_fx_ten
scoreboard players set @s kitpvp.li_ten_tick 16
tag @s add kitpvp.li_tenning
function kitpvp:skill/tainted_enchanter/clear_eggs
function kitpvp:skill/tainted_enchanter/hud_refresh
