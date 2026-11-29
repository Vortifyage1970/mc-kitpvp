# 依次播放 B / C / D
tellraw @a {"text":"[演出] 候选 B：水晶三连（清脆 + 光环）","color":"aqua"}
function kitpvp:debug/fx_b_1
schedule function kitpvp:debug/li_fx_c 60t replace
tellraw @a {"text":"[演出] 候选 C：电子扫描（滴答 + 锁定）","color":"green"}
function kitpvp:debug/fx_c_1
schedule function kitpvp:debug/li_fx_d 60t replace
tellraw @a {"text":"[演出] 候选 D：赌场下注（低频 + 爆点）","color":"light_purple"}
function kitpvp:debug/fx_d_1
