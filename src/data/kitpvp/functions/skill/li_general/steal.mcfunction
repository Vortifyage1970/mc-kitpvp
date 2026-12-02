# 只清带 KitAWP:1b 的弓
clear @s minecraft:bow{KitAWP:1b}

title @s actionbar {"text":"这把弓不属于你，已没收","color":"red"}
playsound minecraft:entity.item.break master @s ~ ~ ~ 0.8 1.0

tellraw @a [{"text":"[!] ","color":"red","bold":true},{"selector":"@s","color":"white"},{"text":" 捡走了李将军的 AWP，30 秒后归还","color":"gray"}]

schedule function kitpvp:skill/li_general/return 600t replace
