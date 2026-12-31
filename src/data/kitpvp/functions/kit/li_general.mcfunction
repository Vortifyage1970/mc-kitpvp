# 历史·李将军（kit = 98）：照抄弓箭手；弓是「AWP」（力量 VII / 冲击 I / 持弓移速 -85%），换弹每次 2 发
function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 98
tag @s add kitpvp.arrow_user
scoreboard players set @s kitpvp.lives 3

item replace entity @s armor.head with minecraft:iron_helmet{Unbreakable:1b}
item replace entity @s armor.chest with minecraft:leather_chestplate{Unbreakable:1b,display:{color:4162579}}
item replace entity @s armor.legs with minecraft:leather_leggings{Unbreakable:1b,display:{color:4162579}}
item replace entity @s armor.feet with minecraft:leather_boots{Unbreakable:1b,display:{color:4162579}}

item replace entity @s weapon.mainhand with minecraft:iron_sword{Unbreakable:1b,display:{Name:'{"text":"小刀"}'},AttributeModifiers:[{AttributeName:"minecraft:generic.attack_damage",Name:"kitpvp.lg_sword_damage",Amount:3.0,Operation:0,UUID:[I;98,0,0,1],Slot:"mainhand"},{AttributeName:"minecraft:generic.attack_speed",Name:"kitpvp.lg_sword_speed",Amount:-2.8,Operation:0,UUID:[I;98,0,0,2],Slot:"mainhand"},{AttributeName:"minecraft:generic.movement_speed",Name:"kitpvp.lg_sword_move",Amount:0.15,Operation:1,UUID:[I;98,0,0,3],Slot:"mainhand"}]}

give @s minecraft:cooked_mutton 24
give @s minecraft:arrow 2

tag @s add kitpvp.selected
function kitpvp:skill/li_general/give_bow

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"李将军","color":"gold","bold":true}]
execute at @s run playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 0.55 1.4
scoreboard players add @s kitpvp.archer_shot 0
scoreboard players operation @s kitpvp.archer_shot_last = @s kitpvp.archer_shot
