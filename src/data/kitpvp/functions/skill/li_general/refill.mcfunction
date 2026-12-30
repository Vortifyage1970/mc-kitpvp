clear @s minecraft:arrow

# 清掉地上的箭，防「丢箭→换弹→捡回」刷超过本职业上限
kill @e[type=minecraft:item,nbt={Item:{id:"minecraft:arrow"}}]

give @s minecraft:arrow 2

title @s actionbar {"text":"换弹完成：2 支箭","color":"gold"}
playsound minecraft:item.crossbow.loading_end master @s ~ ~ ~ 0.8 1.3

# 冷却 600 刻（30 秒）必须写在最后一行，否则同函数里靠它判定的行全被自己拦死
scoreboard players set @s kitpvp.li_reload 600
