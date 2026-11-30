# legs 护甲池（合计 128）：protection 28 / projectile_protection 28 / fire_protection 28 / blast_protection 28 / thorns 8 / swift_sneak 8
scoreboard players set #bk_r kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 64
execute if score #bk_r kitpvp.game matches 0..27 run function kitpvp:skill/enchanter/apply_legs_protection
execute if score #bk_r kitpvp.game matches 28..55 run function kitpvp:skill/enchanter/apply_legs_projectile_protection
execute if score #bk_r kitpvp.game matches 56..83 run function kitpvp:skill/enchanter/apply_legs_fire_protection
execute if score #bk_r kitpvp.game matches 84..111 run function kitpvp:skill/enchanter/apply_legs_blast_protection
execute if score #bk_r kitpvp.game matches 112..119 run function kitpvp:skill/enchanter/apply_legs_thorns
execute if score #bk_r kitpvp.game matches 120..127 run function kitpvp:skill/enchanter/apply_legs_swift_sneak
