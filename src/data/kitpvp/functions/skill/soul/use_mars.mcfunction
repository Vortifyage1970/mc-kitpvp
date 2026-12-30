# 首行推进快照，漏写会每刻重复触发
scoreboard players operation @s kitpvp.soul_mars_last = @s kitpvp.soul_mars_used

# 上一发还没结束就再用：先收掉旧巨人，避免两只叠在一起
execute if entity @s[tag=kitpvp.soul_mars_active] run function kitpvp:skill/soul/mars_expire

# 清掉刷怪蛋刷出的那只劫掠兽（载体）
execute at @s run kill @e[type=minecraft:ravager,tag=kitpvp.soul_mars_token,distance=..16]

tellraw @a [{"text":"❖ ","color":"gold","bold":true},{"text":"火星魂石·地鸣","color":"dark_red","bold":true},{"text":" ❖","color":"gold","bold":true}]
execute as @a at @s run playsound minecraft:entity.warden.roar master @s ~ ~ ~ 0.9 0.7
execute as @a at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.8 0.6

execute at @s run function kitpvp:skill/soul/mars_spawn
# 生灵节奏与火星地鸣完全一致：每 40 刻（2 秒）在巨人处刷一只地球生灵
scoreboard players set #soul_mars_wild_timer kitpvp.game 40

tag @s add kitpvp.soul_mars_active
scoreboard players set @s kitpvp.soul_mars_timer 400

# Seek only after play has selected the installed NBS adapter.
execute as @a run function kitpvp:music/rumbling/play
execute if entity @a[tag=nbs_TheRumblin] run function kitpvp:music/rumbling/tail
execute unless entity @a[tag=nbs_TheRumblin] run function kitpvp:skill/soul/mars_legacy_tail

title @s actionbar {"text":"魂石·地鸣：巨人 20 秒","color":"dark_red"}
