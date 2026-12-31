# 天堂制造：一次全图加速 —— 所有参战玩家获得速度 80（放大 1 秒）；首行推进快照（同表渔夫），漏写会连放
scoreboard players operation @s kitpvp.halley_last = @s kitpvp.halley_used

execute if entity @s[tag=kitpvp.pve_fighting] run effect give @a[tag=kitpvp.pve_fighting] minecraft:speed 1 80 true
execute unless entity @s[tag=kitpvp.in_pve] run effect give @a[tag=!kitpvp.in_pve,tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator] minecraft:speed 1 80 true
title @s actionbar {"text":"天堂制造","color":"gold"}
playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 1 0.8
particle minecraft:end_rod ~ ~1 ~ 0.5 0.7 0.5 0.15 14 normal
particle minecraft:wax_on ~ ~1 ~ 0.36 0.32 0.36 0.05 8 normal

# 蛋生出来的岩浆怪收掉
execute at @s run kill @e[tag=kitpvp.halley_token,distance=..16]
execute if score @s kitpvp.halley_cd matches ..0 run scoreboard players set @s kitpvp.halley_cd 1000
