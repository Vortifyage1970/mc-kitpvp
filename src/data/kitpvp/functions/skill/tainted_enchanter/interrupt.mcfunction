scoreboard players set @s kitpvp.draw_fx 0
# 只中断当前技能，普通死亡保留保底、装备和共享冷却。
tag @s remove kitpvp.li_tenning
scoreboard players set @s kitpvp.li_ten_left 0
scoreboard players set @s kitpvp.li_ten_tick 0
execute if entity @s[tag=kitpvp.ench_domain] run function kitpvp:skill/tainted_enchanter/end
