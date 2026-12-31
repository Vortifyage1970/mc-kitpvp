execute at @s run function kitpvp:fx/soul
# 首行推进快照，漏写会每刻重复触发
scoreboard players operation @s kitpvp.soul_mars_last = @s kitpvp.soul_mars_used

# 上一发还没结束就再用：先收掉旧巨人，避免两只叠在一起
execute if entity @s[tag=kitpvp.soul_mars_active] run function kitpvp:skill/soul/mars_expire

# 清掉刷怪蛋刷出的那只劫掠兽（载体）
execute at @s run kill @e[type=minecraft:ravager,tag=kitpvp.soul_mars_token,distance=..16,sort=nearest,limit=1]

tellraw @a [{"text":"❖ ","color":"gold","bold":true},{"text":"火星魂石·地鸣","color":"dark_red","bold":true},{"text":" ❖","color":"gold","bold":true}]
execute as @a at @s run playsound minecraft:entity.warden.roar master @s ~ ~ ~ 0.9 0.7
execute as @a at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.8 0.6

# 竞技场有顶，按场内地面高度生成，避免出生在天花板外。
execute if entity @s[tag=kitpvp.pve_fighting] at @s positioned ~ 42 ~ run function kitpvp:skill/soul/mars_spawn
execute unless entity @s[tag=kitpvp.in_pve] at @s run function kitpvp:skill/soul/mars_spawn
# 生灵节奏与火星地鸣完全一致：每 40 刻（2 秒）在巨人处刷一只地球生灵
scoreboard players set @s kitpvp.mars_spawn_cd 40

execute unless entity @a[tag=kitpvp.soul_mars_active] unless score #mars_active kitpvp.game matches 1 run function kitpvp:skill/soul/mars_music
tag @s add kitpvp.soul_mars_active
scoreboard players set @s kitpvp.soul_mars_timer 400

title @s actionbar {"text":"魂石·地鸣：巨人 20 秒","color":"dark_red"}
