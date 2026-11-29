# 十连演出：三列滚轮先后停下 → 爆奖。10 秒 = 200 刻。
# 用法：/function kitpvp:debug/li_fx_ten
tellraw @a {"text":"[演出] 十连","color":"gold"}
scoreboard players set #fx_four kitpvp.game 4
scoreboard players set #fx_ten kitpvp.game 1
function kitpvp:debug/fx_ten_tick
