# 剑池（128）：锋利 45 / 火焰附加 19 / 击退 30 / 横扫 12 / 亡灵杀手 22（攻速 15 已平分给击退与火附）
scoreboard players set #bk_r kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 64
execute unless data entity @s Inventory[{Slot:0b,id:"minecraft:golden_sword"}] run title @s actionbar {"text":"剑不在第 1 格：这一发剑附魔作废","color":"red"}
execute if score #bk_r kitpvp.game matches 0..44 run function kitpvp:skill/book15/sw_sharpness
execute if score #bk_r kitpvp.game matches 45..63 run function kitpvp:skill/book15/sw_fire_aspect
execute if score #bk_r kitpvp.game matches 64..93 run function kitpvp:skill/book15/sw_knockback
execute if score #bk_r kitpvp.game matches 94..105 run function kitpvp:skill/book15/sw_sweeping
execute if score #bk_r kitpvp.game matches 106..127 run function kitpvp:skill/book15/sw_smite
