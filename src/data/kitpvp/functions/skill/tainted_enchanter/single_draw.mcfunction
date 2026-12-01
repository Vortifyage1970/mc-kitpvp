# 单抽结算（只在共享冷却结束时调用）：先写冷却（1 秒），再扣血、演出、抽卡，最后清掉两个蛋
scoreboard players set @s kitpvp.li_cd 20
damage @s 3 minecraft:magic
execute at @s run function kitpvp:skill/tainted_enchanter/fx/li_fx_test2
function kitpvp:skill/tainted_enchanter/pull
function kitpvp:skill/tainted_enchanter/clear_eggs
function kitpvp:skill/tainted_enchanter/hud_refresh
