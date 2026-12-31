# 归还倒计时恰好遇到换弹时，检查副手和本人刚丢出的弓。
execute unless data entity @s Inventory[{id:"minecraft:bow",tag:{KitAWP:1b}}] run function kitpvp:skill/li_general/check_loose
