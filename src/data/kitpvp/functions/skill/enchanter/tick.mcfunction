# 附魔师每刻：剑回到主手就摘掉等待标记，立刻把攒满的蓄力花掉；顺带把提示计时减一
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run tag @s remove kitpvp.ench_wait
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run function kitpvp:skill/enchanter/ench_check
execute if score @s kitpvp.ench_hint matches 1.. run scoreboard players remove @s kitpvp.ench_hint 1
# 每刻把剑上的攻速行重写一遍：clear 再 set，永远只有一行、永远是当前层数
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} if score @s kitpvp.ench_aspd matches 1.. run function kitpvp:skill/enchanter/sword_lore_sync
function kitpvp:skill/enchanter/sw_pending_apply
# 每秒在动作栏报一次当前攻速（只读分数，不碰物品 NBT——剑上的 Lore 那条路在 1.20.1 不可靠）
execute if score @s kitpvp.ench_rd matches ..0 run scoreboard players set @s kitpvp.ench_rd 20
scoreboard players remove @s kitpvp.ench_rd 1
execute if score @s kitpvp.ench_rd matches 1 run function kitpvp:skill/enchanter/speed_readout
