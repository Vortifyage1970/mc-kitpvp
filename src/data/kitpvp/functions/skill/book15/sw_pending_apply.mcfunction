# 每刻：主手拿着金剑就补一次排队的剑附魔
execute if score @s kitpvp.bk_sw_pending matches 1.. if data entity @s SelectedItem{id:"minecraft:golden_sword"} run function kitpvp:skill/book15/sw_pending_one
