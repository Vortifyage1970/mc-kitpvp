tellraw @s [{"text":"═══════ 职业战争 ═══════","color":"gold","bold":true}]
tellraw @s [{"text":"[ 选择职业 ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:kit/list"},"hoverEvent":{"action":"show_text","contents":[{"text":"查看职业并选择","color":"gray"}]}}]
tellraw @s [{"text":"[ 选择地图 ]","color":"aqua","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:map/select_menu"},"hoverEvent":{"action":"show_text","contents":[{"text":"选择对战地图","color":"gray"}]}}]
tellraw @s [{"text":"[ 试炼场地 ]","color":"light_purple","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:trial/menu"},"hoverEvent":{"action":"show_text","contents":[{"text":"靶场 / 竞技场 / 农场 / 收容所（自由测试）","color":"gray"}]}}]
tellraw @s [{"text":"[ 初始化我 ]","color":"red","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:lobby/reset_self"},"hoverEvent":{"action":"show_text","contents":[{"text":"重置自身状态","color":"gray"}]}}]

tellraw @s [{"text":"═════════════════════","color":"gold","bold":true}]
