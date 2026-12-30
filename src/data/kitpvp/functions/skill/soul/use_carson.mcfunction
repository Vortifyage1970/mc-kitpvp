# 纵火狂魂石：1 秒内随机召唤 5 只「暴徒」，其自爆属性与混沌纵火狂完全一致（自爆节拍复用全局 boom 时钟）
scoreboard players operation @s kitpvp.soul_carson_last = @s kitpvp.soul_carson_used

# 保留使用者身份，仅取最近一个载体的落点。没有载体时不能在使用者身上补召。
execute at @s at @e[type=wither_skeleton,tag=kitpvp.soul_carson_token,distance=..16,sort=nearest,limit=1] run function kitpvp:skill/soul/carson_place
