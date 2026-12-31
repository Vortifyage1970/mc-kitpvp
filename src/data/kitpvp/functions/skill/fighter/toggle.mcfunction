scoreboard players add @s kitpvp.stance 1
execute if score @s kitpvp.stance matches 2 run scoreboard players set @s kitpvp.stance 0
execute unless entity @s[tag=kitpvp.invincible] run effect clear @s minecraft:resistance
function kitpvp:skill/fighter/gear
clear @s minecraft:fox_spawn_egg{KitSkillFighter:1b}
execute if score @s kitpvp.stance matches 0 run give @s minecraft:fox_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"开启横扫架势","italic":false}'},KitSkillFighter:1b}
execute if score @s kitpvp.stance matches 1 run give @s minecraft:fox_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"关闭横扫架势","italic":false}'},KitSkillFighter:1b}
execute if score @s kitpvp.stance matches 0 at @s run particle minecraft:dust 1 0.76 0.2 1.25 ~ ~0.65 ~ 0.36 0.32 0.36 0.05 10 normal
execute if score @s kitpvp.stance matches 1 at @s run particle minecraft:sweep_attack ~ ~1 ~ 0.36 0.32 0.36 0.05 1 normal
execute if score @s kitpvp.stance matches 0 at @s run particle minecraft:wax_on ~ ~0.8 ~ 0.36 0.32 0.36 0.05 8 normal
execute if score @s kitpvp.stance matches 1 at @s run particle minecraft:crit ~ ~1 ~ 0.36 0.32 0.36 0.05 9 normal
