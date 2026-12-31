tag @s remove kitpvp.pve_watch_pending
gamemode spectator @s
tp @s 1001.5 55 1000.5 0 30
tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"你出局了，先看着队友打。","color":"gray"}]
tellraw @s {"text":"[ 返回主大厅 ]","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:pve/leave"}}
