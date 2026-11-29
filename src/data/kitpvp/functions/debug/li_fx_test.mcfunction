# 抽卡演出候选：四套依次播放，每套开头用聊天栏报编号
# 用法：/function kitpvp:debug/li_fx_test
tellraw @a {"text":"[演出] 候选 A：老虎机快进（升调 + 开奖）","color":"gold"}
function kitpvp:debug/fx_a_1
schedule function kitpvp:debug/li_fx_b 60t replace
