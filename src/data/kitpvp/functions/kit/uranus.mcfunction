function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 73
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3
item replace entity @s armor.head with minecraft:leather_helmet{Unbreakable:1b,display:{color:255}}
item replace entity @s armor.chest with minecraft:iron_chestplate{Unbreakable:1b}
item replace entity @s armor.legs with minecraft:leather_leggings{Unbreakable:1b,display:{color:255}}
item replace entity @s armor.feet with minecraft:leather_boots{Enchantments:[{id:"minecraft:frost_walker",lvl:2s}],AttributeModifiers:[{AttributeName:"generic.armor",Name:"generic.armor",Amount:1,Operation:0,UUID:[I;73,0,0,1],Slot:"feet"}],Unbreakable:1b,display:{color:255}}
item replace entity @s weapon.mainhand with minecraft:iron_axe{KitIcebreaker:1b,Unbreakable:1b,display:{Name:'{"text":"破冰斧","italic":false,"color":"aqua"}'},AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"attack_damage",Amount:6d,Operation:0,UUID:[I;231,730,8,0],Slot:"mainhand"},{AttributeName:"generic.attack_speed",Name:"attack_speed",Amount:-3.0d,Operation:0,UUID:[I;231,730,8,1],Slot:"mainhand"}]}
give @s minecraft:snowball{KitFrost:1b} 12
scoreboard players set @s kitpvp.ur_snow 0
give @s minecraft:bee_spawn_egg{KitDrone:1b,display:{Name:'{"text":"寒霜无人机","italic":false,"color":"aqua"}'},EntityTag:{id:"minecraft:bee",Tags:["kitpvp.frost_drone","kitpvp.frost_new"],CustomName:'{"text":"寒霜无人机","color":"aqua"}',CustomNameVisible:1b,PersistenceRequired:1b,Health:20f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}],CannotEnterHiveTicks:999999}} 2
scoreboard players set @s kitpvp.ur_bee 0
give @s minecraft:cooked_cod 32
tellraw @s [{"text":"已选择 天王星","color":"aqua"},{"text":"  用雪球和无人机积攒寒冷，看到雪花就用破冰斧！","color":"gray"}]
execute at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.55 1.4
execute at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 0.22 1.75
