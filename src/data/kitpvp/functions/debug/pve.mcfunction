# 试炼：尸潮（PVE）菜单 —— debug/on 里的 ▶ pve
tellraw @s [{"text":"══════ 试炼 · 尸潮 ══════","color":"red","bold":true}]
tellraw @s [{"text":"[ 加入尸潮 ]","color":"yellow","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:pve/join"},"hoverEvent":{"action":"show_text","contents":"先在大厅选好职业，再加入队列"}}]
tellraw @s [{"text":"[ 退出队列 ]","color":"gray","clickEvent":{"action":"run_command","value":"/function kitpvp:pve/leave"},"hoverEvent":{"action":"show_text","contents":"从队列里退出"}}]
tellraw @s [{"text":"[ 开始 ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:pve/start"},"hoverEvent":{"action":"show_text","contents":"把队列里的人一起送进竞技场，8 波防守"}}]
tellraw @s [{"text":"[ 强制结束 ]","color":"red","clickEvent":{"action":"run_command","value":"/function kitpvp:pve/end"},"hoverEvent":{"action":"show_text","contents":"立刻清场并回大厅"}}]
tellraw @s [{"text":"[ 返回 ]","color":"gray","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/on"},"hoverEvent":{"action":"show_text","contents":"回到 debug 菜单"}}]
tellraw @s [{"text":"══════════════════════","color":"red","bold":true}]
