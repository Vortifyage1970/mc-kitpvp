# 保留原来的 2 刻补扫，并在死亡动画结束后处理延迟掉落。开局会取消这两次任务。
execute if score #state kitpvp.game matches 0 run function kitpvp:map/clear_drops
execute if score #state kitpvp.game matches 0 run schedule function kitpvp:map/finish_restore 23t replace
