scoreboard players set #global kitpvp.map 16
scoreboard players set #global kitpvp.map_random 0

tellraw @s [{"text":"[地图] ","color":"aqua","bold":true},{"text":"已选择：","color":"gray"},{"text":"平顶山","color":"yellow","bold":true}]
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5
