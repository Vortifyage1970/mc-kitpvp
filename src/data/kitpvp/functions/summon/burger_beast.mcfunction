particle minecraft:item minecraft:bread ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
particle minecraft:item minecraft:cooked_beef ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
particle minecraft:item minecraft:kelp ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal
# 汉堡兽（参照 1.12.2 原版）：50 血僵尸、完全免疫击退、超高攻击、超大追踪范围
# 头/双手橙色混凝土粉末（原版肉饼外观），金靴(冰霜行者)/金护腿/金胸甲；抗性 V + 跳跃提升 VI + 海豚的恩惠 常驻
# 移速不写在 Attributes 里（写 Base 会整体替换掉僵尸默认移速、变得很怪），改由主手物品给 +0.19
# 防溺尸：金靴带冰霜行者（把脚下水冻成冰，让怪踩冰不潜水）+ 海豚的恩惠；⚠ 深水仍可能潜水满 30 秒变溺尸
# 对**所有**玩家敌对（不加入任何队）
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.burger_beast"],CustomName:'{"text":"汉堡兽"}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:50f,Attributes:[{Name:"minecraft:generic.max_health",Base:50.0},{Name:"minecraft:generic.knockback_resistance",Base:1.0},{Name:"minecraft:generic.attack_damage",Base:150.0},{Name:"minecraft:generic.follow_range",Base:85.0}],HandItems:[{id:"minecraft:orange_concrete_powder",Count:1b,tag:{AttributeModifiers:[{AttributeName:"minecraft:generic.movement_speed",Name:"kitpvp.burger_speed",Amount:0.19,Operation:0,UUID:[I;89,0,1,1],Slot:"mainhand"}]}},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:golden_boots",Count:1b,tag:{Unbreakable:1b,Enchantments:[{id:"minecraft:frost_walker",lvl:2}]}},{id:"minecraft:golden_leggings",Count:1b},{id:"minecraft:golden_chestplate",Count:1b},{id:"minecraft:orange_concrete_powder",Count:1b}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
# 原版每 2 秒刷新：抗性提升 V（amplifier 4）+ 跳跃提升 VI（amplifier 5）。这里用常驻等价
effect give @e[tag=kitpvp.burger_beast] minecraft:resistance infinite 4 true
effect give @e[tag=kitpvp.burger_beast] minecraft:jump_boost infinite 5 true
# 海豚的恩惠（游泳提速）
effect give @e[tag=kitpvp.burger_beast] minecraft:dolphins_grace infinite 0 true
execute if entity @s[type=player,tag=kitpvp.pve_fighting] run tag @e[tag=kitpvp.burger_beast,tag=!kitpvp.wave_unit,distance=..2] add kitpvp.pve_wild
