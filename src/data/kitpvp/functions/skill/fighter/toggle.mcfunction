scoreboard players add @s kitpvp.stance 1
execute if score @s kitpvp.stance matches 2 run scoreboard players set @s kitpvp.stance 0
execute unless entity @s[tag=kitpvp.invincible] run effect clear @s minecraft:resistance
execute if score @s kitpvp.empowered matches 0 run effect clear @s minecraft:strength
function kitpvp:skill/fighter/gear
clear @s minecraft:fox_spawn_egg{KitSkillFighter:1b}
execute if score @s kitpvp.stance matches 0 run give @s minecraft:fox_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"开启横扫架势","italic":false}'},KitSkillFighter:1b}
execute if score @s kitpvp.stance matches 1 run give @s minecraft:fox_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"关闭横扫架势","italic":false}'},KitSkillFighter:1b}
