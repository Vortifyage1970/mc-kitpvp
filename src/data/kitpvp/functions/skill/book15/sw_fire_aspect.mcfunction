# 剑附魔：火焰附加（前 9 格找 KitEnch 金剑）
function kitpvp:skill/book15/sw_find
execute if score #sw_slot kitpvp.game matches 0.. run function kitpvp:skill/book15/sw_do_fire_aspect
execute if score #sw_slot kitpvp.game matches 0.. run function kitpvp:skill/book15/sw_put
execute if score #sw_slot kitpvp.game matches -1 run title @s actionbar {"text":"剑不在前 9 格：这一发剑附魔作废","color":"red"}
