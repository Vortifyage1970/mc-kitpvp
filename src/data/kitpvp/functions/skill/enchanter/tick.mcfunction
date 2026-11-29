# 附魔师每刻：剑回到主手就摘掉等待标记，立刻把攒满的蓄力花掉；顺带把提示计时减一
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run tag @s remove kitpvp.ench_wait
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run function kitpvp:skill/enchanter/ench_check
execute if score @s kitpvp.ench_hint matches 1.. run scoreboard players remove @s kitpvp.ench_hint 1
# 攻速只跟“手上是不是金剑”绑定：拿起来挂、放下摘（不再改物品 NBT）
function kitpvp:skill/enchanter/sw_pending_apply
# 动作栏的攻速层数只在“刚把金剑拿起来”时出现一次，之后自己淡出；升级时另行提示
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} unless score @s kitpvp.ench_held matches 1 run function kitpvp:skill/enchanter/speed_readout
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run scoreboard players set @s kitpvp.ench_held 1
execute unless data entity @s SelectedItem{id:"minecraft:golden_sword"} run scoreboard players set @s kitpvp.ench_held 0
# 手持金剑时每秒在动作栏报一次攻速层数（不再往剑上写 Lore，1.20.1 那条路不可靠）
