# 传送触发区块加载。技能和初始召唤运行前，只清本局场地已有的物品和经验。
scoreboard players operation #restored_map kitpvp.game = #global kitpvp.map
function kitpvp:map/clear_drops
scoreboard players set #restored_map kitpvp.game 0
