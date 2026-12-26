function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 79
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3

item replace entity @s armor.head with minecraft:leather_helmet{Unbreakable:1b,AttributeModifiers:[{AttributeName:"generic.armor",Name:"armor",Amount:2d,Operation:0,UUID:[I;231,782,4,0],Slot:"head"}]}
item replace entity @s armor.chest with minecraft:leather_chestplate{Unbreakable:1b,AttributeModifiers:[{AttributeName:"generic.armor",Name:"armor",Amount:4d,Operation:0,UUID:[I;231,784,5,0],Slot:"chest"}]}
item replace entity @s armor.legs with minecraft:golden_leggings{Unbreakable:1b}
item replace entity @s armor.feet with minecraft:golden_boots{Unbreakable:1b}
item replace entity @s weapon.mainhand with minecraft:golden_axe{Unbreakable:1b,AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"attack_damage",Amount:8d,Operation:0,UUID:[I;231,782,8,0],Slot:"mainhand"},{AttributeName:"generic.attack_speed",Name:"attack_speed",Amount:-3d,Operation:0,UUID:[I;231,782,8,1],Slot:"mainhand"}]}
give @s minecraft:cooked_beef 12
scoreboard players add #next_owner kitpvp.game 1
scoreboard players operation @s kitpvp.bond = #next_owner kitpvp.game
scoreboard players set @s kitpvp.momentum 0
scoreboard players set @s kitpvp.walk4 0
scoreboard players set @s kitpvp.sprint4 0
scoreboard players set @s kitpvp.blows 0
scoreboard players set @s kitpvp.milk 0
scoreboard players set @s kitpvp.burst 0

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"冲锋手","color":"aqua","bold":true}]
playsound minecraft:ui.button.click master @s ~ ~ ~ 1 1.2
