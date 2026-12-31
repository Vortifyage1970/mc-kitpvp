# 瞬伤在下一刻治疗亡灵。只给本轮第一座可修复且未满血的炮台显示粒子。
execute if score #repaired kitpvp.game matches 0 store result score #fx_turret_hp kitpvp.game run data get entity @s Health 100
execute if score #repaired kitpvp.game matches 0 store result score #fx_turret_max kitpvp.game run attribute @s minecraft:generic.max_health get 100
execute if score #repaired kitpvp.game matches 0 if score #fx_turret_hp kitpvp.game < #fx_turret_max kitpvp.game at @s run particle minecraft:happy_villager ~ ~1 ~ 0.36 0.32 0.36 0.05 6 normal
execute if score #repaired kitpvp.game matches 0 store success score #repaired kitpvp.game run effect give @s minecraft:instant_damage 1 0 true
