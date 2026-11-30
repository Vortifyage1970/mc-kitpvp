# 自检：把坐骑身上真正的 CustomName 原文打出来（data get 的回显被地图关了，这里临时打开）
gamerule sendCommandFeedback true
say ===== 坐骑实际 NBT =====
data get entity @e[tag=kitpvp.earth_hogrider_mount,limit=1,sort=nearest] CustomName
data get entity @e[tag=kitpvp.earth_hogrider_mount,limit=1,sort=nearest] CustomNameVisible
say ===== 骑手实际 NBT =====
data get entity @e[tag=kitpvp.earth_hogrider,limit=1,sort=nearest] CustomName
gamerule sendCommandFeedback false
