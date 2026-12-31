# 单抽用正数记录帧，十连从 -200 递增至 0。每名玩家独立，不抢全局 schedule。
execute if score @s kitpvp.draw_fx matches 1.. run function kitpvp:skill/tainted_enchanter/fx/single_tick
execute if score @s kitpvp.draw_fx matches ..-1 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_tick
# 里·附魔师每刻：冷却、蛋派发、领域、临时强化
scoreboard players set #li_ready kitpvp.game 0
execute if score @s kitpvp.li_cd matches 1 run scoreboard players set #li_ready kitpvp.game 1
execute if score #tick_slow4 kitpvp.game matches 0 run scoreboard players set #li_ready kitpvp.game 1
execute if score @s kitpvp.li_cd matches 1.. run scoreboard players remove @s kitpvp.li_cd 1
execute if score @s kitpvp.li_single_used > @s kitpvp.li_single_last run function kitpvp:skill/tainted_enchanter/single_use
execute if score @s kitpvp.li_ten_used > @s kitpvp.li_ten_last run function kitpvp:skill/tainted_enchanter/ten_use
execute if score @s kitpvp.li_cd matches ..0 if score #li_ready kitpvp.game matches 1 run function kitpvp:skill/tainted_enchanter/give_eggs
execute if entity @s[tag=kitpvp.li_tenning] run function kitpvp:skill/tainted_enchanter/ten_pulse
execute if score @s kitpvp.ench_domain_cd matches 1.. run scoreboard players remove @s kitpvp.ench_domain_cd 1
execute if entity @s[tag=kitpvp.ench_domain] run function kitpvp:skill/tainted_enchanter/tick_domain
execute if score @s kitpvp.ench_tmp matches 1.. run scoreboard players remove @s kitpvp.ench_tmp 1
execute if score @s kitpvp.ench_tmp matches ..0 if score @s kitpvp.ench_tmp_kind matches 1.. run function kitpvp:skill/tainted_enchanter/tmp_expire
function kitpvp:skill/enchanter/sw_pending_apply
