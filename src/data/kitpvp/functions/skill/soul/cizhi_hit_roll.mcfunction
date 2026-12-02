# 8 x 1in2 拼 0..255，再对 20 取模；余 0..3 = 20%（取模偏斜下约 20.3%）
scoreboard players set @s kitpvp.soul_cz_rng 0
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 1
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 2
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 4
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 8
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 16
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 32
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 64
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.soul_cz_rng 128
scoreboard players operation @s kitpvp.soul_cz_rng %= #cz20 kitpvp.game
execute if score @s kitpvp.soul_cz_rng matches ..3 run function kitpvp:skill/soul/cizhi_pull
