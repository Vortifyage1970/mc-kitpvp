# 里·药剂师（kit = 35）：减益投掷手。一技能三瓶喷溅共享 50 秒冷却；秘药三瓶每条命一次、死亡补满
function kitpvp:util/clear_player

scoreboard players set @s kitpvp.kit 35
tag @s add kitpvp.selected

item replace entity @s armor.head with minecraft:leather_helmet{Unbreakable:1b,display:{color:4878892},Enchantments:[{id:"minecraft:protection",lvl:3}]}
item replace entity @s armor.chest with minecraft:leather_chestplate{Unbreakable:1b,display:{color:4878892},Enchantments:[{id:"minecraft:protection",lvl:1}]}
item replace entity @s armor.legs with minecraft:leather_leggings{Unbreakable:1b,display:{color:4878892},Enchantments:[{id:"minecraft:protection",lvl:1}]}
item replace entity @s armor.feet with minecraft:leather_boots{Unbreakable:1b,display:{color:4878892},Enchantments:[{id:"minecraft:protection",lvl:3}]}

item replace entity @s weapon.mainhand with minecraft:stone_sword{Unbreakable:1b}

give @s minecraft:cooked_beef 14

scoreboard players set @s kitpvp.cd 0
tag @s remove kitpvp.tainted_alchemist_elixir_used
function kitpvp:skill/tainted_alchemist/give_splash
function kitpvp:skill/tainted_alchemist/give_elixir

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"里·药剂师","color":"dark_red","bold":true}]
tellraw @s [{"text":"右键「药剂」投出三瓶之一，冷却 50 秒后补满；「秘药」每条命一次","color":"dark_gray"}]
execute at @s run playsound minecraft:entity.splash_potion.break master @s ~ ~ ~ 0.55 1.25
