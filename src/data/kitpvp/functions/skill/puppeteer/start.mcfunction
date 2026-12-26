gamemode spectator @s
execute if entity @s[tag=kitpvp.double_soul] run effect give @s minecraft:mining_fatigue 8 2 true
# 重生后读取原版最后死亡坐标。只在同维度 PVP 使用。
data modify storage kitpvp:puppet pos set value [0d,0d,0d]
summon minecraft:marker ~ ~ ~ {Tags:["kitpvp.soul_pos"]}
execute store result storage kitpvp:puppet pos[0] double 1 run data get entity @s LastDeathLocation.pos[0]
execute store result storage kitpvp:puppet pos[1] double 1 run data get entity @s LastDeathLocation.pos[1]
execute store result storage kitpvp:puppet pos[2] double 1 run data get entity @s LastDeathLocation.pos[2]
data modify entity @e[type=marker,tag=kitpvp.soul_pos,limit=1] Pos set from storage kitpvp:puppet pos
execute at @e[type=marker,tag=kitpvp.soul_pos,limit=1] positioned ~0.5 ~ ~0.5 run function kitpvp:skill/puppeteer/manifest
kill @e[type=marker,tag=kitpvp.soul_pos]
tag @s remove kitpvp.double_soul
scoreboard players set @s kitpvp.waitSoul 161
