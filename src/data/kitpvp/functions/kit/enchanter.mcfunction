# 附魔师（kit = 15）：金套 + 金剑 + 《神学大全》——以书为唯一成长来源（2026-11-30 改版）
function kitpvp:util/clear_player
scoreboard players set @s kitpvp.kit 15
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3

attribute @s minecraft:generic.max_health base set 20
attribute @s minecraft:generic.movement_speed base set 0.1

item replace entity @s armor.head with minecraft:golden_helmet{Unbreakable:1b,KitEnch:1b,Trim:{material:"minecraft:emerald",pattern:"minecraft:vex"}}
item replace entity @s armor.chest with minecraft:golden_chestplate{Unbreakable:1b,KitEnch:1b,Trim:{material:"minecraft:emerald",pattern:"minecraft:vex"}}
item replace entity @s armor.legs with minecraft:golden_leggings{Unbreakable:1b,KitEnch:1b,Trim:{material:"minecraft:emerald",pattern:"minecraft:vex"}}
item replace entity @s armor.feet with minecraft:golden_boots{Unbreakable:1b,KitEnch:1b,Trim:{material:"minecraft:emerald",pattern:"minecraft:vex"}}
item replace entity @s hotbar.0 with minecraft:golden_sword{Unbreakable:1b,KitEnch:1b}
item replace entity @s hotbar.1 with minecraft:cooked_beef 24
item replace entity @s hotbar.2 with minecraft:book{KitBook:1b,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}],display:{Name:'{"text":"《神学大全》","color":"gold","italic":false}',Lore:['{"text":"主手：-35% 移速、+1 攻击力、生命恢复 I","color":"gray","italic":false}','{"text":"副手：-10% 移速（升级速度减半）","color":"gray","italic":false}','{"text":"拿着它才会成长：附近越多人升得越快","color":"dark_gray","italic":false}']}}

# 成长：单一等级 bk_lv；bk_acc 是当前周期已积累刻数；bk_half=1 表示还没领「半级补偿」
scoreboard players set @s kitpvp.bk_lv 0
scoreboard players set @s kitpvp.bk_acc 0
scoreboard players set @s kitpvp.bk_sfx 0
scoreboard players set @s kitpvp.bk_half 1
scoreboard players set @s kitpvp.bk_th 800
scoreboard players set @s kitpvp.bk_sw_pending 0
# 旧的两条充能线已废：分数归零，避免残留影响（里·附魔师仍在用这套 ench_* 分数）
scoreboard players set @s kitpvp.ench_sw 0
scoreboard players set @s kitpvp.ench_ap 0
scoreboard players set @s kitpvp.ench_sword 0
scoreboard players set @s kitpvp.ench_armor 0
scoreboard players set @s kitpvp.ench_sw_fill 0
scoreboard players set @s kitpvp.ench_ap_fill 0
scoreboard players set @s kitpvp.ench_pending 0
tag @s remove kitpvp.ench_wait
tag @s remove kitpvp.ench_domain
scoreboard players set @s kitpvp.bk_slot 0
function kitpvp:skill/book15/assign_slot
function kitpvp:skill/book15/name_refresh
function kitpvp:skill/book15/hud_show

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"附魔师","color":"light_purple","bold":true}]
tellraw @s [{"text":"拿《神学大全》才会成长：6 格有人 15 秒 / 14 格有人 25 秒 / 其余 40 秒升 1 级（副手翻倍）","color":"dark_gray"}]
tellraw @s [{"text":"1~9 级每级五件一起升；满 9 级后每级随机一件 +1","color":"dark_gray"}]
