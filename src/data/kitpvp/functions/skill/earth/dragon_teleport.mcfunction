# @s = 刚挨了一下、还没走的那只龙蛋：1 秒冷却，跳一次
execute if score @s kitpvp.dg_cd matches 1.. run return 0
scoreboard players set @s kitpvp.dg_cd 20
execute at @s run playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1.0 1.0
execute at @s run particle minecraft:portal ~ ~1 ~ 0.6 1.2 0.6 0.4 60 force
spreadplayers ~ ~ 6 12 false @s
execute at @s run playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1.0 0.9
execute at @s run particle minecraft:portal ~ ~1 ~ 0.6 1.2 0.6 0.3 50 force
execute at @s run particle minecraft:dragon_breath ~ ~1 ~ 0.4 0.6 0.4 0.2 30 force
