tellraw @s [{"text":"═══════ 职业战争 ═══════","color":"gold","bold":true}]
tellraw @s [{"text":"[ 选择职业 ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:kit/list"},"hoverEvent":{"action":"show_text","contents":[{"text":"查看职业并选择","color":"gray"}]}}]
tellraw @s [{"text":"[ 个性化 ]  ","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:lobby/personal"}},{"text":"音乐盒 · 职业皮肤 · 成就","color":"gray"}]
tellraw @s [{"text":"[ 选择地图 ]","color":"aqua","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:map/select_menu"},"hoverEvent":{"action":"show_text","contents":[{"text":"选择对战地图","color":"gray"}]}}]
tellraw @s [{"text":"[ 初始化我 ]","color":"red","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:lobby/reset_self"},"hoverEvent":{"action":"show_text","contents":[{"text":"重置自身状态","color":"gray"}]}}]

tellraw @s [{"text":"═════════════════════","color":"gold","bold":true}]
