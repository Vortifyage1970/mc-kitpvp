# 混沌战士（kit = 45）：铁盔 + 锁链胸甲 + 锁链护腿 + 锁链靴（合计护甲 12）
# 手上永远一把"耗材"：耐久 2~5 次，用完记分板清零 → 清主手、播损坏音、无缝发下一把（见 kit/chaos_use）
function kitpvp:util/clear_player

scoreboard players set @s kitpvp.kit 45
tag @s add kitpvp.selected
tag @s add kitpvp.arrow_user
scoreboard players set @s kitpvp.alive 1

item replace entity @s armor.head with minecraft:iron_helmet{Unbreakable:1b}
item replace entity @s armor.chest with minecraft:chainmail_chestplate{Unbreakable:1b}
item replace entity @s armor.legs with minecraft:chainmail_leggings{Unbreakable:1b}
item replace entity @s armor.feet with minecraft:chainmail_boots{Unbreakable:1b}
scoreboard players set @s kitpvp.lives 3
function kitpvp:skill/chaos/start

give @s minecraft:cooked_beef 18
give @s minecraft:spyglass{ChaosToken:1b,Unbreakable:1b,display:{Name:'{"text":"混沌重铸","color":"dark_purple","italic":false}'}} 1
# 《神学大全》：主手 -35% 移速 / +1 攻击力（副手无效）；换武器时给新武器抽 5 次附魔并念诗；耐久 2 次
give @s minecraft:book{KitChaosTome:1b,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}],display:{Name:'{"text":"《神学大全》","color":"gold","italic":false}',Lore:['{"text":"求道者以为知识永远是祝福。","color":"dark_purple","italic":false}','{"text":"实际上，他们只是会将诅咒化作力量，无论代价。","color":"gray","italic":false}']}} 1
scoreboard players set @s kitpvp.tome_uses 2
tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"混沌战士","color":"dark_purple","bold":true}]
playsound minecraft:ui.button.click master @s ~ ~ ~ 1 1.2
