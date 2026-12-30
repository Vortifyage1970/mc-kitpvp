scoreboard players operation #cast kitpvp.mars_link = @s kitpvp.mars_link
execute as @e[tag=kitpvp.soul_mars_giant] if score @s kitpvp.mars_link = #cast kitpvp.mars_link run kill @s
execute as @e[tag=kitpvp.soul_mars_controller] if score @s kitpvp.mars_link = #cast kitpvp.mars_link run kill @s
tag @s remove kitpvp.soul_mars_active
scoreboard players set @s kitpvp.soul_mars_timer 0
scoreboard players set @s kitpvp.mars_spawn_cd 0
execute unless entity @a[tag=kitpvp.soul_mars_active] unless score #mars_active kitpvp.game matches 1 run function kitpvp:skill/soul/mars_stop
title @s actionbar {"text":"魂石·地鸣已结束","color":"gray"}
