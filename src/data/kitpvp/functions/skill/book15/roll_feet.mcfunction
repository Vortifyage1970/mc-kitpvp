# feet 护甲池（合计 128）：protection 24 / projectile_protection 24 / fire_protection 24 / blast_protection 24 / thorns 8 / depth_strider 6 / feather_falling 6 / frost_walker 6 / soul_speed 6
scoreboard players set #bk_r kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 8
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 16
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 32
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_r kitpvp.game 64
execute if score #bk_r kitpvp.game matches 0..23 run function kitpvp:skill/enchanter/apply_feet_protection
execute if score #bk_r kitpvp.game matches 24..47 run function kitpvp:skill/enchanter/apply_feet_projectile_protection
execute if score #bk_r kitpvp.game matches 48..71 run function kitpvp:skill/enchanter/apply_feet_fire_protection
execute if score #bk_r kitpvp.game matches 72..95 run function kitpvp:skill/enchanter/apply_feet_blast_protection
execute if score #bk_r kitpvp.game matches 96..103 run function kitpvp:skill/enchanter/apply_feet_thorns
execute if score #bk_r kitpvp.game matches 104..109 run function kitpvp:skill/enchanter/apply_feet_depth_strider
execute if score #bk_r kitpvp.game matches 110..115 run function kitpvp:skill/enchanter/apply_feet_feather_falling
execute if score #bk_r kitpvp.game matches 116..121 run function kitpvp:skill/enchanter/apply_feet_frost_walker
execute if score #bk_r kitpvp.game matches 122..127 run function kitpvp:skill/enchanter/apply_feet_soul_speed
