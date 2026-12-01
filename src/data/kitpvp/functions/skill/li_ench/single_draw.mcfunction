# 单抽结算（只在冷却结束时由 single_use 调用）：先写冷却，再扣血、演出、抽卡
scoreboard players set @s kitpvp.li_single_cd 20
damage @s 3 minecraft:magic
execute at @s run function kitpvp:debug/li_fx_test2
function kitpvp:skill/li_ench/pull
function kitpvp:skill/li_ench/hud_refresh
