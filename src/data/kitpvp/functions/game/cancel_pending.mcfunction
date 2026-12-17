# 切换回合时取消旧任务。保留 game/reset 兼容升级前已排队的结算。
schedule clear kitpvp:game/reset
schedule clear kitpvp:game/finish_reset
schedule clear kitpvp:game/timer_tick
schedule clear kitpvp:game/wolf_sweep
schedule clear kitpvp:game/li_purge_verify
schedule clear kitpvp:map/after_restore
schedule clear kitpvp:map/finish_restore
scoreboard players set #lipurge kitpvp.game 0
scoreboard players set #restored_map kitpvp.game 0
