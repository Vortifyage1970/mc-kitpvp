# 海王星 72。旧版铁头换皮头，锁链胸靴与铁腿不变。
function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 72
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3
item replace entity @s armor.head with minecraft:leather_helmet{Unbreakable:1b,display:{color:13158}}
item replace entity @s armor.chest with minecraft:chainmail_chestplate{Unbreakable:1b}
item replace entity @s armor.legs with minecraft:iron_leggings{Unbreakable:1b}
item replace entity @s armor.feet with minecraft:chainmail_boots{Unbreakable:1b}
item replace entity @s weapon.mainhand with minecraft:stone_sword{KitNeptuneSword:1b,Unbreakable:1b}
give @s minecraft:snowball{KitRiptide:1b,display:{Name:'{"text":"裂潮","color":"aqua","italic":false}'}} 3
give @s minecraft:baked_potato 30
scoreboard players set @s kitpvp.np_cd 0
scoreboard players set @s kitpvp.np_hit 0
scoreboard players set @s kitpvp.np_wave 0
scoreboard players set @s kitpvp.np_need 8
scoreboard players set @s kitpvp.np_time 0
scoreboard players set @s kitpvp.np_load 0
scoreboard players set @s kitpvp.np_use 0
tellraw @s [{"text":"已选择 海王星","color":"aqua"},{"text":"  石剑每三击浮空，八击获得首次集体失重。","color":"gray"}]
playsound minecraft:ui.button.click master @s ~ ~ ~ 1 1.2
