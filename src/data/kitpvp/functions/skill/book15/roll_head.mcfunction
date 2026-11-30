# head 护甲池（合计 128）：protection 26 / projectile_protection 26 / fire_protection 26 / blast_protection 26 / thorns 8 / respiration 12 / aqua_affinity 4
scoreboard players set #bk_r kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 64
execute if score #bk_r kitpvp.game matches 0..25 run function kitpvp:skill/enchanter/apply_head_protection
execute if score #bk_r kitpvp.game matches 26..51 run function kitpvp:skill/enchanter/apply_head_projectile_protection
execute if score #bk_r kitpvp.game matches 52..77 run function kitpvp:skill/enchanter/apply_head_fire_protection
execute if score #bk_r kitpvp.game matches 78..103 run function kitpvp:skill/enchanter/apply_head_blast_protection
execute if score #bk_r kitpvp.game matches 104..111 run function kitpvp:skill/enchanter/apply_head_thorns
execute if score #bk_r kitpvp.game matches 112..123 run function kitpvp:skill/enchanter/apply_head_respiration
execute if score #bk_r kitpvp.game matches 124..127 run function kitpvp:skill/enchanter/apply_head_aqua_affinity
