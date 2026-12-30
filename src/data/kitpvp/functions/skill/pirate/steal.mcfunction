# 原持有人的归还倒计时由投掷者进度触发。
clear @s minecraft:crossbow{KitCrossbow:1b}

title @s actionbar {"text":"这把弩不属于你，已没收","color":"red"}
playsound minecraft:entity.item.break master @s ~ ~ ~ 0.8 1.0

tellraw @a [{"text":"[!] ","color":"red","bold":true},{"selector":"@s","color":"white"},{"text":" 捡走了海盗的大型手炮，30 秒后归还","color":"gray"}]
