# 《神学大全》结算：主手从书切换到下一把混沌武器时触发（书是池子武器，耐久 2 次走碎刃流程）
tag @s remove kitpvp.tome_armed

# 1) 按表·附魔师的剑池/权重抽 5 次附魔（sw_roll_one = 锋利45 / 火附19 / 击退30 / 横扫12 / 亡杀22）
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one

# 2) 随机念一句表·附魔师的诗（16 句，广播）
function kitpvp:skill/book15/poem

playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.6 1.2
title @s actionbar {"text":"《神学大全》的诅咒已注入下一把武器","color":"dark_purple"}
