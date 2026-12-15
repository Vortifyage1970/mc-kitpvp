# 仅结算期允许定时重置。手动重置仍走 game/reset。
execute if score #state kitpvp.game matches 2 run function kitpvp:game/reset
