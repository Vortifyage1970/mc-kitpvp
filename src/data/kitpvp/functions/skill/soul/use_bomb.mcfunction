execute at @s run function kitpvp:fx/soul
# 炸弹兵魂石：放下时 + 放下 10 秒后，在除使用者外的每名参战玩家处各落一枚核弹（同炸弹兵核弹，半径 63）
scoreboard players operation @s kitpvp.soul_bomb_last = @s kitpvp.soul_bomb_used

execute at @s run kill @e[type=minecraft:hoglin,tag=kitpvp.soul_bomb_token,distance=..16,sort=nearest,limit=1]

# 第一波：放下时立刻
tag @s add kitpvp.soul_bomb_self
execute as @a[tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,tag=!kitpvp.in_trial,tag=!kitpvp.respawn_pending,gamemode=survival,tag=!kitpvp.soul_bomb_self] at @s run function kitpvp:summon/bomber_nuke
tag @s remove kitpvp.soul_bomb_self

scoreboard players set @s kitpvp.soul_bomb_timer 200
tag @s add kitpvp.soul_bomb_active

title @s actionbar {"text":"魂石·核弹：10 秒后第二波核弹","color":"red"}
playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.6 1.2
