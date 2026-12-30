function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 78
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3

item replace entity @s armor.head with minecraft:air
item replace entity @s armor.chest with minecraft:air
item replace entity @s armor.legs with minecraft:air
item replace entity @s armor.feet with minecraft:air
item replace entity @s weapon.mainhand with minecraft:fox_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"开启横扫架势","italic":false}'},KitSkillFighter:1b}
give @s minecraft:cooked_porkchop 18
scoreboard players set @s kitpvp.stance 0
scoreboard players set @s kitpvp.fist 0
scoreboard players set @s kitpvp.growth 0
scoreboard players set @s kitpvp.blows 0
scoreboard players set @s kitpvp.fistBank 0
scoreboard players set @s kitpvp.empowered 0
scoreboard players set @s kitpvp.ft_use 0
scoreboard players set @s kitpvp.ft_power 0
function kitpvp:skill/fighter/gear

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"斗士","color":"aqua","bold":true}]
execute at @s run playsound minecraft:entity.player.attack.knockback master @s ~ ~ ~ 0.55 1.15
