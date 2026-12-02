# 纵火狂魂石：1 秒内随机召唤 5 只「暴徒」，其自爆属性与混沌纵火狂完全一致（自爆节拍复用全局 boom 时钟）
scoreboard players operation @s kitpvp.soul_carson_last = @s kitpvp.soul_carson_used

execute at @s run kill @e[type=minecraft:wither_skeleton,tag=kitpvp.soul_carson_token,distance=..16]

scoreboard players set @s kitpvp.soul_carson_left 5
scoreboard players set @s kitpvp.soul_carson_timer 20
tag @s add kitpvp.soul_carson_active

title @s actionbar {"text":"魂石·纵火：1 秒内召来 5 只暴徒","color":"red"}
playsound minecraft:entity.blaze.shoot master @s ~ ~ ~ 0.8 0.9
