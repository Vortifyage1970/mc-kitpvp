# 先按归属过滤，再只修最近的一座。亡灵通过瞬伤回血。
scoreboard players set #repaired kitpvp.game 0
execute at @s as @e[tag=kitpvp.turret,distance=..4,sort=nearest] if score @s kitpvp.turret_owner = #ttid kitpvp.game run function kitpvp:skill/tainted_archer/repair_one
execute if score #repaired kitpvp.game matches 1 run scoreboard players set @s kitpvp.turret_heal_cd 20
