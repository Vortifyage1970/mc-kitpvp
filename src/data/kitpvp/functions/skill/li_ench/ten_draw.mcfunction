# 十连结算（只在冷却结束时由 ten_use 调用）：先写冷却，再扣血、演出、连抽 10 次
scoreboard players set @s kitpvp.li_ten_cd 200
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
function kitpvp:skill/li_ench/hud_refresh
