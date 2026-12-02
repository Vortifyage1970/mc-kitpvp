# 《神学大全》换手结算：主手从书切到一把混沌武器的那一 tick 触发
# 1) 按表·附魔师的剑池/权重抽 5 次附魔（sw_roll_one = 锋利45 / 火附19 / 击退30 / 横扫12 / 亡杀22）
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one
function kitpvp:skill/book15/sw_roll_one

# 2) 随机念一句表·附魔师的诗（16 句，广播）
function kitpvp:skill/book15/poem

# 3) 书耐久 -1（共 2 点）；归零即燃尽
scoreboard players remove @s kitpvp.tome_uses 1
execute if score @s kitpvp.tome_uses matches 1.. run title @s actionbar [{"text":"《神学大全》余 ","color":"gold"},{"score":{"name":"@s","objective":"kitpvp.tome_uses"}},{"text":" 次","color":"gold"}]
execute if score @s kitpvp.tome_uses matches 1.. run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.6 1.2
execute unless score @s kitpvp.tome_uses matches 1.. run clear @s minecraft:book{KitChaosTome:1b}
execute unless score @s kitpvp.tome_uses matches 1.. run title @s actionbar {"text":"《神学大全》已燃尽","color":"red"}
execute unless score @s kitpvp.tome_uses matches 1.. run playsound minecraft:entity.item.break master @s ~ ~ ~ 1.0 0.8
