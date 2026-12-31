execute at @s run function kitpvp:fx/soul
# 烛之武魂石：20 秒内，每次攻击有 20% 几率把被攻击的玩家传送到另一名玩家处（同烛之武「辞锋」的传送）
scoreboard players operation @s kitpvp.soul_cizhi_last = @s kitpvp.soul_cizhi_used

execute at @s run kill @e[type=minecraft:rabbit,tag=kitpvp.soul_cizhi_token,distance=..16,sort=nearest,limit=1]

scoreboard players set @s kitpvp.soul_cizhi_timer 400
tag @s add kitpvp.soul_cizhi_active

title @s actionbar {"text":"魂石·辞锋：20 秒内攻击有 20% 几率传送对手","color":"gold"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.2
