# 十连结算（只在共享冷却结束时调用）：先写冷却（10 秒），再扣血、演出、连抽 10 次，最后清掉两个蛋
scoreboard players set @s kitpvp.li_cd 200
damage @s 20 minecraft:magic
execute at @s run function kitpvp:debug/li_fx_ten
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/clear_eggs
function kitpvp:skill/li_ench/hud_refresh
