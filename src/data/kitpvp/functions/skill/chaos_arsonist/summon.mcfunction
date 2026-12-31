particle minecraft:campfire_cosy_smoke ~ ~0.55 ~ 0.36 0.32 0.36 0.05 3 normal
particle minecraft:flame ~ ~0.5 ~ 0.36 0.32 0.36 0.05 5 normal
# 四种形态等概率：直接掷 0..3（两个 1in2，精确均匀，不存在取模偏斜）
# 0 火骷髅 / 1 小僵尸 / 2 TNT 骷髅 / 3 盾僵尸
scoreboard players set @s kitpvp.rng 0
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 1
execute if predicate kitpvp:random/1in2 run scoreboard players add @s kitpvp.rng 2

execute if score @s kitpvp.rng matches 0 run function kitpvp:skill/chaos_arsonist/summon_skeleton_fire
execute if score @s kitpvp.rng matches 1 run function kitpvp:skill/chaos_arsonist/summon_zombie_baby
execute if score @s kitpvp.rng matches 2 run function kitpvp:skill/chaos_arsonist/summon_skeleton_tnt
execute if score @s kitpvp.rng matches 3 run function kitpvp:skill/chaos_arsonist/summon_zombie_shield

# 归属：把刚召出的这只暴徒拉进主人的队（不然它会回头打主人）
function kitpvp:skill/chaos_arsonist/link
