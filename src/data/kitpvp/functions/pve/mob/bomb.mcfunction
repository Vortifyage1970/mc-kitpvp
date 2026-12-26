# 大炸弹：0.5 秒引信、半径 2 的瞬爆苦力怕。出场必须给警告，否则等于偷袭
function kitpvp:pve/earth/before
function kitpvp:summon/earth_big_bomb
function kitpvp:pve/earth/after
execute as @a[tag=kitpvp.in_pve] at @s run playsound minecraft:entity.creeper.primed master @s ~ ~ ~ 1.2 0.8
particle minecraft:flame ~ ~1 ~ 0.6 0.6 0.6 0.02 20 normal
