# 三档密度：L 轻 → M 中 → H 重，每套隔 4 秒
tellraw @s {"text":"[演出] L：轻（每拍 3~5 音）","color":"green"}
function kitpvp:debug/fx_l_1
schedule function kitpvp:debug/li_fx_m 80t replace
