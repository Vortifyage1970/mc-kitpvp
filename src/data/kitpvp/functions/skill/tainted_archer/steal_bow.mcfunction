# 只清带 KitTaintedBow:1b 的弓
clear @s minecraft:bow{KitTaintedBow:1b}

title @s actionbar {"text":"这把弓不属于你，已没收","color":"red"}
playsound minecraft:entity.item.break master @s ~ ~ ~ 0.8 1.0

tellraw @a [{"text":"[!] ","color":"red","bold":true},{"selector":"@s","color":"white"},{"text":" 捡走了里·弓箭手的弓，30 秒后归还","color":"gray"}]
