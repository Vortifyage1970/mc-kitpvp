# 到期：清掉魂石给的药水（喷溅 + 饮用两种物品都清，只认 KitSoulPotion 标记）
clear @s minecraft:splash_potion{KitSoulPotion:1b}
clear @s minecraft:potion{KitSoulPotion:1b}

tag @s remove kitpvp.soul_potion_active
scoreboard players set @s kitpvp.soul_potion_timer 0

title @s actionbar {"text":"魂石·药剂已消散","color":"gray"}
