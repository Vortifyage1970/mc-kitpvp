# 讲解石：掉一滴血就离场（不打折、不免疫，一碰就没）
execute as @e[tag=kitpvp.earth_explainer] store result score @s kitpvp.nb_hp run data get entity @s Health 100
execute as @e[tag=kitpvp.earth_explainer] if score @s kitpvp.nb_hp < @s kitpvp.nb_prev run function kitpvp:skill/earth/explainer_leave
execute as @e[tag=kitpvp.earth_explainer] run scoreboard players operation @s kitpvp.nb_prev = @s kitpvp.nb_hp

# 滑冰者：铺雪 / 滑行音效合成一条每刻扫描（两个计时在函数内部自己判断，省一遍 @e 过滤）
execute as @e[tag=kitpvp.earth_skater] at @s run function kitpvp:skill/earth/skater_tick
# 矿车：40 秒寿命，到点连船带蠹虫自毁；蠹虫没了就顺手清掉孤儿船
execute as @e[tag=kitpvp.earth_minecart,scores={kitpvp.minecart_life=1..}] run scoreboard players remove @s kitpvp.minecart_life 1
execute as @e[tag=kitpvp.earth_minecart,scores={kitpvp.minecart_life=..0},tag=!kitpvp.earth_minecart_stopped] at @s run function kitpvp:skill/earth/minecart_stop
