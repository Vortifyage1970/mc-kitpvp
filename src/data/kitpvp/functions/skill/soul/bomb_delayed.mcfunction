# 第二波核弹：在除使用者外的每名参战玩家处各落一枚（同炸弹兵核弹）
tag @s add kitpvp.soul_bomb_self
execute as @a[tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,tag=!kitpvp.in_trial,tag=!kitpvp.respawn_pending,gamemode=survival,tag=!kitpvp.soul_bomb_self] at @s run function kitpvp:summon/bomber_nuke
tag @s remove kitpvp.soul_bomb_self

tag @s remove kitpvp.soul_bomb_active
scoreboard players set @s kitpvp.soul_bomb_timer 0
title @s actionbar {"text":"魂石·核弹：第二波已落下","color":"red"}
