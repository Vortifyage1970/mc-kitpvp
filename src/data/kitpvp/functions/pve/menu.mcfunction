tellraw @s {"text":"══════ 竞技场 I ══════","color":"gold","bold":true}
tellraw @s {"text":"先选职业，再加入队伍。一个人也能开局，队友倒下后可以继续观战。","color":"gray"}
tellraw @s {"text":"每波都有时限，波次之间不会回满血。","color":"yellow"}
execute if entity @s[tag=kitpvp.in_lobby,tag=!kitpvp.in_pve,tag=!kitpvp.bonus_on] run tellraw @s [{"text":"[ 人数加成：关 ]","color":"white","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:pve/bonus_on"}},{"text":"  点击开启，仅对自己生效","color":"gray"}]
execute if entity @s[tag=kitpvp.in_lobby,tag=!kitpvp.in_pve,tag=kitpvp.bonus_on] run tellraw @s [{"text":"[ 人数加成：开 ]","color":"green","clickEvent":{"action":"run_command","value":"/function kitpvp:pve/bonus_off"}},{"text":"  点击关闭，仅对自己生效","color":"gray"}]
tellraw @s {"text":"单人：最大生命 +20、挑战者之盾、5 个附魔金苹果。双人：盾和 1 个附魔金苹果。三人及以上无加成。","color":"gray"}
tellraw @s {"text":"使用加成仍可获得其他成就，但无法解锁「非人类」。","color":"yellow"}
execute if score #pve kitpvp.game matches 1.. run tellraw @s {"text":"本轮挑战进行中，请等这轮结束。","color":"red"}
execute if score #pve kitpvp.game matches 0 run tellraw @s [{"text":"队伍  ","color":"gray"},{"selector":"@a[tag=kitpvp.pve_queued]","color":"white"}]
execute if entity @s[tag=kitpvp.in_lobby,tag=!kitpvp.selected] run tellraw @s {"text":"[ 选择职业 ]","color":"green","clickEvent":{"action":"run_command","value":"/function kitpvp:kit/list"}}
execute if score #pve kitpvp.game matches 0 if entity @s[tag=kitpvp.in_lobby,tag=kitpvp.selected,tag=!kitpvp.pve_queued] run tellraw @s {"text":"[ 加入队伍 ]","color":"green","clickEvent":{"action":"run_command","value":"/function kitpvp:pve/join"}}
execute if entity @s[tag=kitpvp.pve_queued] run tellraw @s [{"text":"[ 开始挑战 ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/function kitpvp:pve/start"}},{"text":"  [ 退出队伍 ]","color":"gray","clickEvent":{"action":"run_command","value":"/function kitpvp:pve/leave"}}]
tellraw @s {"text":"[ 返回主菜单 ]","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:lobby/menu"}}
tellraw @s {"text":"[ 我的记录 ]","color":"aqua","clickEvent":{"action":"run_command","value":"/personal records"}}
execute if score @s kitpvp.retry matches 1.. if entity @s[tag=kitpvp.in_lobby,tag=!kitpvp.ready,tag=!kitpvp.pve_queued] if score #pve kitpvp.game matches 0 run tellraw @s {"text":"[ 用上次职业再战 ]","color":"gold","clickEvent":{"action":"run_command","value":"/function kitpvp:pve/retry"}}
