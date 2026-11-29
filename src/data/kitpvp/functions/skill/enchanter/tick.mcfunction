# 附魔师每刻：剑回到主手就摘掉等待标记，立刻把攒满的蓄力花掉；顺带把提示计时减一
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run tag @s remove kitpvp.ench_wait
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run function kitpvp:skill/enchanter/ench_check
execute if score @s kitpvp.ench_hint matches 1.. run scoreboard players remove @s kitpvp.ench_hint 1

# 剑上的攻速行自愈：item_modify 是一次性写入，换手 / 切格 / 丢捡之后可能整行消失或残留两行。
# 每刻只做两次廉价检查（没有 Lore 了，或者多出一行），只有真出问题才整段重写。
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} if score @s kitpvp.ench_aspd matches 1.. unless data entity @s SelectedItem.display.Lore[0] run function kitpvp:skill/enchanter/sword_lore_sync
execute if score @s kitpvp.ench_aspd matches 1.. if data entity @s SelectedItem.display.Lore[1] run function kitpvp:skill/enchanter/sword_lore_sync

function kitpvp:skill/enchanter/sw_pending_apply
