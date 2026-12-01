# 里·附魔师每刻：冷却、蛋派发、领域、临时强化
execute if score @s kitpvp.li_cd matches 1.. run scoreboard players remove @s kitpvp.li_cd 1
execute if score @s kitpvp.li_cd matches ..0 run function kitpvp:skill/tainted_enchanter/give_eggs
execute if score @s kitpvp.li_single_used > @s kitpvp.li_single_last run function kitpvp:skill/tainted_enchanter/single_use
execute if score @s kitpvp.li_ten_used > @s kitpvp.li_ten_last run function kitpvp:skill/tainted_enchanter/ten_use
execute if entity @s[tag=kitpvp.li_tenning] run function kitpvp:skill/tainted_enchanter/ten_pulse
execute if score @s kitpvp.ench_domain_cd matches 1.. run scoreboard players remove @s kitpvp.ench_domain_cd 1
execute if entity @s[tag=kitpvp.ench_domain] run function kitpvp:skill/tainted_enchanter/tick_domain
execute if score @s kitpvp.ench_tmp matches 1.. run scoreboard players remove @s kitpvp.ench_tmp 1
execute if score @s kitpvp.ench_tmp matches ..0 if score @s kitpvp.ench_tmp_kind matches 1.. run function kitpvp:skill/tainted_enchanter/tmp_expire
function kitpvp:skill/enchanter/sw_pending_apply
