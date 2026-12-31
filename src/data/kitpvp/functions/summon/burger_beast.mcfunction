execute if entity @s[type=player,tag=kitpvp.skin.burger.gold_manager] run particle minecraft:item minecraft:gold_nugget ~ ~1.4 ~ 0.38 0.45 0.38 0.15 15 normal
particle minecraft:item minecraft:bread ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
particle minecraft:item minecraft:cooked_beef ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
particle minecraft:item minecraft:kelp ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
# 汉堡兽（参照 1.12.2 原版）：50 血僵尸、完全免疫击退、超高攻击、超大追踪范围
# 头换成「麦当劳」玩家头颅（与金牌店长皮肤同款），金色护甲加金·coast 纹饰；抗性 V + 跳跃提升 VI + 海豚的恩惠 常驻
# 移速不写在 Attributes 里（写 Base 会整体替换掉僵尸默认移速、变得很怪），改由主手物品给 +0.19
# 防溺尸：金靴带冰霜行者（把脚下水冻成冰，让怪踩冰不潜水）+ 海豚的恩惠；⚠ 深水仍可能潜水满 30 秒变溺尸
# 对**所有**玩家敌对（不加入任何队）
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.burger_beast","kitpvp.burger_new"],CustomName:'{"text":"汉堡兽"}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:50f,Attributes:[{Name:"minecraft:generic.max_health",Base:50.0},{Name:"minecraft:generic.knockback_resistance",Base:1.0},{Name:"minecraft:generic.attack_damage",Base:150.0},{Name:"minecraft:generic.follow_range",Base:85.0}],HandItems:[{id:"minecraft:orange_concrete_powder",Count:1b,tag:{AttributeModifiers:[{AttributeName:"minecraft:generic.movement_speed",Name:"kitpvp.burger_speed",Amount:0.19,Operation:0,UUID:[I;89,0,1,1],Slot:"mainhand"}]}},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:golden_boots",Count:1b,tag:{Unbreakable:1b,Trim:{material:"minecraft:gold",pattern:"minecraft:coast"},Enchantments:[{id:"minecraft:frost_walker",lvl:2}]}},{id:"minecraft:golden_leggings",Count:1b,tag:{Unbreakable:1b,Trim:{material:"minecraft:gold",pattern:"minecraft:coast"}}},{id:"minecraft:golden_chestplate",Count:1b,tag:{Unbreakable:1b,Trim:{material:"minecraft:gold",pattern:"minecraft:coast"}}},{id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Name:"麦当劳"},display:{Name:'{"text":"麦当劳","color":"red","bold":true}'}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
execute if entity @s[type=player,tag=kitpvp.skin.burger.gold_manager] run data modify entity @e[tag=kitpvp.burger_new,limit=1,distance=..2] ArmorItems[3].tag.SkullOwner set value {Id:[I;1749,9312,7123,666],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWFmOTk2M2MzZTJkNWRhZTY2MGNjY2U4MzllY2FjOWRiOWIxYTJjNzU3NTViN2ZlMmNjMWNkYjhjMTIyNTIifX19"}]}}
tag @e[tag=kitpvp.burger_new,distance=..2] remove kitpvp.burger_new
# 原版每 2 秒刷新：抗性提升 V（amplifier 4）+ 跳跃提升 VI（amplifier 5）。这里用常驻等价
effect give @e[tag=kitpvp.burger_beast] minecraft:resistance infinite 4 true
effect give @e[tag=kitpvp.burger_beast] minecraft:jump_boost infinite 5 true
# 海豚的恩惠（游泳提速）
effect give @e[tag=kitpvp.burger_beast] minecraft:dolphins_grace infinite 0 true
execute if entity @s[type=player,tag=kitpvp.pve_fighting] run tag @e[tag=kitpvp.burger_beast,tag=!kitpvp.wave_unit,distance=..2] add kitpvp.pve_wild
