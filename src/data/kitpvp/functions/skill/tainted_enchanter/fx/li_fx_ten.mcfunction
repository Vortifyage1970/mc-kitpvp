# 十连演出：三列滚轮先后停下 → 爆奖。10 秒 = 200 刻。
# 用法：/function kitpvp:skill/tainted_enchanter/fx/li_fx_ten
scoreboard players set #fx_four kitpvp.game 4
scoreboard players set #fx_ten kitpvp.game 1
tag @a remove kitpvp.fx_owner
tag @s add kitpvp.fx_owner
function kitpvp:skill/tainted_enchanter/fx/fx_ten_tick
