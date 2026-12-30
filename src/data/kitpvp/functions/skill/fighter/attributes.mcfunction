# 架势随玩家生效。按基础拳伤和攻速赋值，力量 II 仍由我无提供。
execute if score @s kitpvp.stance matches 0 run attribute @s minecraft:generic.attack_damage base set 4
execute if score @s kitpvp.stance matches 0 run attribute @s minecraft:generic.attack_speed base set 1.8
execute if score @s kitpvp.stance matches 1 run attribute @s minecraft:generic.attack_damage base set 3
execute if score @s kitpvp.stance matches 1 run attribute @s minecraft:generic.attack_speed base set 6
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-000000007801
execute if score @s kitpvp.stance matches 1 run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-000000007801 fighter_sweep 0.15 multiply_base
execute if score @s kitpvp.stance matches 0 run attribute @s minecraft:generic.knockback_resistance base set 0
execute if score @s kitpvp.stance matches 1 run attribute @s minecraft:generic.knockback_resistance base set 0.1
