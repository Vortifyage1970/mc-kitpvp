# 附魔师每刻：剑回到主手就摘掉等待标记，立刻把攒满的蓄力花掉；顺带把提示计时减一
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run tag @s remove kitpvp.ench_wait
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run function kitpvp:skill/enchanter/ench_check
execute if score @s kitpvp.ench_hint matches 1.. run scoreboard players remove @s kitpvp.ench_hint 1
function kitpvp:skill/enchanter/sw_pending_apply
# 手持金剑时每秒在动作栏报一次攻速层数（不再往剑上写 Lore，1.20.1 那条路不可靠）
execute if score @s kitpvp.ench_rd matches ..0 run scoreboard players set @s kitpvp.ench_rd 20
scoreboard players remove @s kitpvp.ench_rd 1
execute if score @s kitpvp.ench_rd matches 1 if data entity @s SelectedItem{id:"minecraft:golden_sword"} run function kitpvp:skill/enchanter/speed_readout
