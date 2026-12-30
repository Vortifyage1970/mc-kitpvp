# 一次「天堂制造」：所有参战玩家获得速度 80（放大 1 秒），与哈雷彗星本体 cast 一致
effect give @a[tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,tag=!kitpvp.in_trial,tag=!kitpvp.respawn_pending,gamemode=survival] minecraft:speed 1 80 true
title @s actionbar {"text":"天堂制造","color":"gold"}
playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 1 0.8
particle minecraft:flame ~ ~1 ~ 1 1 1 0.2 30 normal
