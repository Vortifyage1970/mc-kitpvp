# 护甲池（128）：保护 29 / 弹射 29 / 火焰 29 / 爆炸 29 / 荆棘 12
scoreboard players set #bk_r kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 64
execute if score #bk_r kitpvp.game matches 0..28 run function kitpvp:skill/enchanter/apply_chest_protection
execute if score #bk_r kitpvp.game matches 29..57 run function kitpvp:skill/enchanter/apply_chest_projectile_protection
execute if score #bk_r kitpvp.game matches 58..86 run function kitpvp:skill/enchanter/apply_chest_fire_protection
execute if score #bk_r kitpvp.game matches 87..115 run function kitpvp:skill/enchanter/apply_chest_blast_protection
execute if score #bk_r kitpvp.game matches 116..127 run function kitpvp:skill/enchanter/apply_chest_thorns
