# 太阳耀斑：11 格内的其他玩家（不含自己）进入 5 秒短波通信干扰；锁 = 本技能自己的冷却（cd，15 秒）
tag @s add kitpvp.sun_self
execute if entity @s[tag=kitpvp.pve_fighting] run effect give @e[tag=kitpvp.pve_mob,distance=..12] minecraft:nausea 10 0 true
execute unless entity @s[tag=kitpvp.in_pve] as @a[tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.sun_self,scores={kitpvp.alive=1},distance=..12] run function kitpvp:skill/sun/flare_hit
tag @s remove kitpvp.sun_self

# 清掉刷怪蛋刷出的蜜蜂
execute at @s run kill @e[type=minecraft:bee,tag=kitpvp.sun_flare_token,distance=..16]

scoreboard players set @s kitpvp.cd 300
tellraw @a [{"text":"☀　","color":"gold"},{"text":"太阳耀斑","color":"yellow","bold":true},{"text":"　☀","color":"gold"}]
execute as @a at @s run playsound minecraft:entity.blaze.shoot master @s ~ ~ ~ 0.9 1.2
execute at @s run function kitpvp:fx/flare
execute at @s run particle minecraft:flame ~ ~1 ~ 0.36 0.32 0.36 0.05 24 normal
