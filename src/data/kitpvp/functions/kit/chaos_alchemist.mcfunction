# 混沌药剂师（kit = 36）：化学试剂大杂烩。一技能三瓶喷溅共享 60 秒冷却；秘药三瓶每条命一次、死亡补满
function kitpvp:util/clear_player

scoreboard players set @s kitpvp.kit 36
tag @s add kitpvp.selected

item replace entity @s armor.head with minecraft:leather_helmet{Unbreakable:1b,display:{color:5112695},Enchantments:[{id:"minecraft:protection",lvl:1}],AttributeModifiers:[{AttributeName:"minecraft:generic.armor",Name:"kitpvp.cal_armor",Amount:2.0,Operation:0,UUID:[I;36,0,0,1],Slot:"head"},{AttributeName:"minecraft:generic.armor_toughness",Name:"kitpvp.cal_toughness",Amount:2.0,Operation:0,UUID:[I;36,0,0,2],Slot:"head"}]}
item replace entity @s armor.chest with minecraft:leather_chestplate{Unbreakable:1b,display:{color:5112695},Enchantments:[{id:"minecraft:protection",lvl:1}]}
item replace entity @s armor.legs with minecraft:leather_leggings{Unbreakable:1b,display:{color:5112695},Enchantments:[{id:"minecraft:protection",lvl:1}]}
item replace entity @s armor.feet with minecraft:leather_boots{Unbreakable:1b,display:{color:5112685},Enchantments:[{id:"minecraft:protection",lvl:1}]}

item replace entity @s weapon.mainhand with minecraft:stone_sword{Unbreakable:1b}

give @s minecraft:cooked_beef 14

scoreboard players set @s kitpvp.cd 0
tag @s remove kitpvp.chaos_alchemist_elixir_used
function kitpvp:skill/chaos_alchemist/give_splash
function kitpvp:skill/chaos_alchemist/give_elixir

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"混沌药剂师","color":"dark_purple","bold":true}]
execute at @s run playsound minecraft:entity.witch.throw master @s ~ ~ ~ 0.55 1.2
