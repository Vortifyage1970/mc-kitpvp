function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 80
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3

item replace entity @s armor.head with minecraft:leather_helmet{Unbreakable:1b}
item replace entity @s armor.chest with minecraft:chainmail_chestplate{Unbreakable:1b}
item replace entity @s armor.legs with minecraft:chainmail_leggings{Unbreakable:1b}
item replace entity @s armor.feet with minecraft:leather_boots{Unbreakable:1b}
item replace entity @s weapon.mainhand with minecraft:stone_sword{Unbreakable:1b}
give @s minecraft:shears{Unbreakable:1b,AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"attack_damage",Amount:6d,Operation:0,UUID:[I;231,782,8,0],Slot:"mainhand"},{AttributeName:"generic.attack_speed",Name:"attack_speed",Amount:-1.6d,Operation:0,UUID:[I;231,782,8,1],Slot:"mainhand"},{AttributeName:"generic.max_health",Name:"max_health",Amount:-0.5d,Operation:1,UUID:[I;231,782,8,2],Slot:"mainhand"},{AttributeName:"generic.movement_speed",Name:"movement_speed",Amount:0.15d,Operation:1,UUID:[I;231,782,8,3],Slot:"mainhand"}],display:{Name:'{"text":"灵魂剪刀","italic":false}'}}
give @s minecraft:ghast_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"灵魂贮存","italic":false}'},KitSkillPuppeteer:1b} 2
give @s minecraft:apple 32
scoreboard players add #next_owner kitpvp.game 1
scoreboard players operation @s kitpvp.bond = #next_owner kitpvp.game
scoreboard players set @s kitpvp.souls 2
scoreboard players set @s kitpvp.boost 0
scoreboard players set @s kitpvp.pp_use 0
scoreboard players set @s kitpvp.waitSoul 0

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"傀儡师","color":"aqua","bold":true}]
execute at @s run playsound minecraft:particle.soul_escape master @s ~ ~ ~ 0.55 1.1
