# chest 护甲池（合计 128）：protection 29 / projectile_protection 29 / fire_protection 29 / blast_protection 29 / thorns 12
scoreboard players set #ench_part kitpvp.game 2
scoreboard players set #bk_r kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 64
execute if score #bk_r kitpvp.game matches 0..28 run function kitpvp:skill/enchanter/en_protection
execute if score #bk_r kitpvp.game matches 29..57 run function kitpvp:skill/enchanter/en_projectile_protection
execute if score #bk_r kitpvp.game matches 58..86 run function kitpvp:skill/enchanter/en_fire_protection
execute if score #bk_r kitpvp.game matches 87..115 run function kitpvp:skill/enchanter/en_blast_protection
execute if score #bk_r kitpvp.game matches 116..127 run function kitpvp:skill/enchanter/en_thorns
