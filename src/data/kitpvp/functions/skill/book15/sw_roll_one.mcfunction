# 消化一次排队的剑附魔（只在主手是金剑时由 sw_pending_one 调）
# 剑池（128）：锋利 45 / 火焰附加 19 / 击退 30 / 横扫 12 / 亡灵杀手 22
scoreboard players set #bk_r kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 64
execute if score #bk_r kitpvp.game matches 0..44 run function kitpvp:skill/enchanter/apply_sword_sharpness
execute if score #bk_r kitpvp.game matches 45..63 run function kitpvp:skill/enchanter/apply_sword_fire_aspect
execute if score #bk_r kitpvp.game matches 64..93 run function kitpvp:skill/enchanter/apply_sword_knockback
execute if score #bk_r kitpvp.game matches 94..105 run function kitpvp:skill/enchanter/apply_sword_sweeping
execute if score #bk_r kitpvp.game matches 106..127 run function kitpvp:skill/enchanter/apply_sword_smite
