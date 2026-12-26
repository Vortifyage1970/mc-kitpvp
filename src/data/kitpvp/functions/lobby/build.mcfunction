# 由 tools/gen_lobby.py 生成。仅在区块已加载时手动布展。
scoreboard players set #placed kitpvp.game 0
function kitpvp:lobby/build_decor
function kitpvp:lobby/build_pads
function kitpvp:lobby/build_stands
function kitpvp:lobby/build_frames
tellraw @s {"text":"已补齐加载区内的职业展位。两翼与中央大厅需分别到场布展。","color":"aqua"}
