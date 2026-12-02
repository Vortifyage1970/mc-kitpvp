# 混沌战士·《神学大全》被动：只有主手生效（-35% 移速、+1 攻击力）；副手完全无效果
# 与表·附魔师同一套属性写法，但去掉了副手的 -10% 与升级成长（本职业不成长，只换附魔）
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000c701
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-00000000c702
execute if score #state kitpvp.game matches 1 if data entity @s SelectedItem.tag.KitChaosTome run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-00000000c701 "kitpvp.tome_slow" -0.35 multiply_base
execute if score #state kitpvp.game matches 1 if data entity @s SelectedItem.tag.KitChaosTome run attribute @s minecraft:generic.attack_damage modifier add 00000000-0000-0000-0000-00000000c702 "kitpvp.tome_dmg" 1 add
