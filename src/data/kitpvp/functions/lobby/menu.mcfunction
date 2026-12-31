tellraw @s [{"text":"═══════ 职业战争 ═══════","color":"gold","bold":true}]
tellraw @s [{"text":"[ 选择职业 ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:kit/list"},"hoverEvent":{"action":"show_text","contents":[{"text":"查看职业并选择","color":"gray"}]}}]
tellraw @s [{"text":"[ 选择地图 ]","color":"aqua","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:map/select_menu"},"hoverEvent":{"action":"show_text","contents":[{"text":"选择对战地图","color":"gray"}]}}]
tellraw @s [{"text":"[ 竞技场 I ]","color":"gold","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:pve/menu"},"hoverEvent":{"action":"show_text","contents":"独自挑战或和朋友一起守住每一波。"}}]

tellraw @s [{"text":"═════════════════════","color":"gold","bold":true}]
