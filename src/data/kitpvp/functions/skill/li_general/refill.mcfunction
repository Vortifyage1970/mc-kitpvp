clear @s minecraft:arrow

# 清掉地上的箭，防「丢箭→换弹→捡回」刷超过本职业上限
kill @e[type=minecraft:item,nbt={Item:{id:"minecraft:arrow"}}]

give @s minecraft:arrow 2

title @s actionbar {"text":"换弹完成：2 支箭","color":"gold"}
playsound minecraft:item.crossbow.loading_end master @s ~ ~ ~ 0.8 1.3
