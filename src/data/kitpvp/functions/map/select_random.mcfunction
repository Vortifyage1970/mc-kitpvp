# 随机地图：把选择交给 start_impl 里的 map/random 掷；map_random=1 让每局结束后重置回 0 重掷
scoreboard players set #global kitpvp.map 0
scoreboard players set #global kitpvp.map_random 1

tellraw @s [{"text":"[地图] ","color":"aqua","bold":true},{"text":"已选择：","color":"gray"},{"text":"随机","color":"light_purple","bold":true}]
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5
