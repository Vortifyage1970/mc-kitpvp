# 单拍：重置计时 → -2.5 血 → 抽一次 → 剩余次数 -1，抽完摘 tag
scoreboard players set @s kitpvp.li_ten_tick 16
damage @s 2.5 minecraft:magic
function kitpvp:skill/tainted_enchanter/pull
scoreboard players remove @s kitpvp.li_ten_left 1
function kitpvp:skill/tainted_enchanter/hud_refresh
execute if score @s kitpvp.li_ten_left matches ..0 run tag @s remove kitpvp.li_tenning
