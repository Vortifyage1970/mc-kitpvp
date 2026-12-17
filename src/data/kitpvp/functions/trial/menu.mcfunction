# 试炼场地菜单：自由测试用，不影响对局（进入后不参与匹配、死亡不计命）
tellraw @s [{"text":"═══════ 试炼场地 ═══════","color":"light_purple","bold":true}]
tellraw @s [{"text":"[ 靶场 ]","color":"yellow","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:trial/enter_range"},"hoverEvent":{"action":"show_text","contents":[{"text":"10 / 15 / 20 / 25 / 30 格标线与靶子，测弓箭与远程技能","color":"gray"}]}}]
tellraw @s [{"text":"[ 小竞技场 ]","color":"red","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:trial/enter_arena"},"hoverEvent":{"action":"show_text","contents":[{"text":"圆形石砖竞技场，测近战与位移技能","color":"gray"}]}}]
tellraw @s [{"text":"[ 农场 ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:trial/enter_farm"},"hoverEvent":{"action":"show_text","contents":[{"text":"耕地 / 水渠 / 谷仓，测农夫与里农夫","color":"gray"}]}}]
tellraw @s [{"text":"[ 收容所 ]","color":"dark_aqua","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:trial/enter_sanctuary"},"hoverEvent":{"action":"show_text","contents":[{"text":"封闭石砖房 + 铁栏隔间 + 玻璃顶，关住召唤物做测试","color":"gray"}]}}]
tellraw @s [{"text":"[ 返回 ]","color":"gray","clickEvent":{"action":"run_command","value":"/function kitpvp:lobby/menu"},"hoverEvent":{"action":"show_text","contents":[{"text":"返回主菜单","color":"gray"}]}}]
tellraw @s [{"text":"═══════════════════════","color":"light_purple","bold":true}]
