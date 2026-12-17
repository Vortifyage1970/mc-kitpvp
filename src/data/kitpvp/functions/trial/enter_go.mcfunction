# 试炼场地真正入场（由 trial/enter 在确认这张场景没人之后调用）
# 试炼期间不参与对局：不进 selected / ready，死亡不计命（见 player/on_death 的 in_trial 豁免）
scoreboard players operation @s kitpvp.trial = #trial kitpvp.game
tag @s add kitpvp.in_trial
tag @s remove kitpvp.selected
tag @s remove kitpvp.ready
tag @s remove kitpvp.ready_pending
tag @s remove kitpvp.in_lobby
tag @s remove kitpvp.spectator

gamemode creative @s
clear @s
effect clear @s
effect give @s minecraft:instant_health 1 5 true
scoreboard players set @s kitpvp.lives 3
scoreboard players set @s kitpvp.alive 1

# 先放好场地（trial/place 里会 forceload，保证区块已加载），再落到出生点
function kitpvp:trial/place
function kitpvp:trial/spawn

tellraw @s [{"text":"[试炼] ","color":"light_purple","bold":true},{"text":"已进入试炼场景，创造模式自由测试。","color":"gray"}]
tellraw @s [{"text":"         ","color":"gray"},{"text":"[ 重放场景 ]","color":"yellow","clickEvent":{"action":"run_command","value":"/function kitpvp:trial/reset"},"hoverEvent":{"action":"show_text","contents":"按当前场地重放一遍模板"}},{"text":"  "},{"text":"[ 试炼菜单 ]","color":"aqua","clickEvent":{"action":"run_command","value":"/function kitpvp:debug/trial"},"hoverEvent":{"action":"show_text","contents":"换一张场景"}},{"text":"  "},{"text":"[ 返回大厅 ]","color":"green","clickEvent":{"action":"run_command","value":"/function kitpvp:trial/leave"},"hoverEvent":{"action":"show_text","contents":"回到主大厅"}}]
