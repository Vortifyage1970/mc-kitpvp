# 召一只随机形态暴徒（四种形态等概率，同混沌纵火狂）—— @s = 落点标记，执行位置 = 召唤点
scoreboard players set @s kitpvp.rng 0
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 1
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 2
execute if score @s kitpvp.rng matches 0 run function kitpvp:skill/chaos_arsonist/summon_skeleton_fire
execute if score @s kitpvp.rng matches 1 run function kitpvp:skill/chaos_arsonist/summon_zombie_baby
execute if score @s kitpvp.rng matches 2 run function kitpvp:skill/chaos_arsonist/summon_skeleton_tnt
execute if score @s kitpvp.rng matches 3 run function kitpvp:skill/chaos_arsonist/summon_zombie_shield
function kitpvp:skill/soul/carson_link
