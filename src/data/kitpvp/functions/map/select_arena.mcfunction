scoreboard players set #global kitpvp.map 2
scoreboard players set #global kitpvp.map_random 0

tellraw @s [{"text":"[地图] ","color":"aqua","bold":true},{"text":"已选择：","color":"gray"},{"text":"竞技场","color":"red","bold":true}]
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5
