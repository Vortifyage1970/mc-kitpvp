# 300 分为 1 点，三星为剑和甲各增加 0.25 点。
scoreboard players add @s kitpvp.ench_sw_fill 75
scoreboard players add @s kitpvp.ench_ap_fill 75
title @s actionbar [{"text":"◆ 蓄力 +0.25 点","color":"light_purple"},{"text":"（剑与甲）","color":"gray"}]
execute if score @s kitpvp.ench_sw_fill matches 300.. run function kitpvp:skill/enchanter/fill_sw
execute if score @s kitpvp.ench_ap_fill matches 300.. run function kitpvp:skill/enchanter/fill_ap
function kitpvp:skill/enchanter/ench_check
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.6 1.6
