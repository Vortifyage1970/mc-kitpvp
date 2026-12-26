function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 90
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3

item replace entity @s armor.head with minecraft:chainmail_helmet{Unbreakable:1b}
item replace entity @s armor.chest with minecraft:leather_chestplate{Unbreakable:1b,AttributeModifiers:[{AttributeName:"generic.armor",Name:"armor",Amount:5d,Operation:0,UUID:[I;231,785,5,0],Slot:"chest"}]}
item replace entity @s armor.legs with minecraft:leather_leggings{Unbreakable:1b,AttributeModifiers:[{AttributeName:"generic.armor",Name:"armor",Amount:4d,Operation:0,UUID:[I;231,784,4,0],Slot:"legs"}]}
item replace entity @s armor.feet with minecraft:chainmail_boots{Unbreakable:1b}
item replace entity @s weapon.mainhand with minecraft:blaze_rod{Unbreakable:1b,AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"attack_damage",Amount:5d,Operation:0,UUID:[I;231,782,8,0],Slot:"mainhand"},{AttributeName:"generic.attack_speed",Name:"attack_speed",Amount:-2.5d,Operation:0,UUID:[I;231,782,8,1],Slot:"mainhand"}],display:{Name:'{"text":"电棍","italic":false}'}}
give @s minecraft:carrot_on_a_stick{Unbreakable:1b,display:{Name:'{"text":"生成b三狼","italic":false}'},wolfRod:1b}
give @s minecraft:baked_potato{display:{Name:'{"text":"韭菜盒子","italic":false}'}} 16
give @s minecraft:bone 64
scoreboard players set @s kitpvp.momentum 0
scoreboard players set @s kitpvp.walk4 0
scoreboard players set @s kitpvp.sneak4 0
scoreboard players set @s kitpvp.wolves 0
scoreboard players set @s kitpvp.cast4 0
scoreboard players set @s kitpvp.bump 0

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"电棍","color":"light_purple","bold":true}]
playsound minecraft:ui.button.click master @s ~ ~ ~ 1 1.2
