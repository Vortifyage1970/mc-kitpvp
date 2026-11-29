# 过载版演出候选：E → F → G，每套隔 4 秒
# 用法：/function kitpvp:debug/li_fx_test2
tellraw @a {"text":"[过载] 候选 E：20 拍连打","color":"red"}
function kitpvp:debug/fx_e_1
schedule function kitpvp:debug/li_fx_f 80t replace
