# 缺哪个补哪个（真丢了的也能自愈），随后关窗。窗口只由"真的放过技能"打开，所以拖动物品不会多给（见 04 §四）
# 起手时不再没收对方的令牌，因此正常流程里只会补回刚用掉的那一枚（2026-11-29）
execute unless data entity @s Inventory[{tag:{KitTaintedFisherBlue:1b}}] run function kitpvp:skill/tainted_fisher/give_blue
execute unless data entity @s Inventory[{tag:{KitTaintedFisherDomain:1b}}] run function kitpvp:skill/tainted_fisher/give_domain

tag @s remove kitpvp.tainted_fisher_handout

title @s actionbar {"text":"两个技能已就绪","color":"dark_aqua"}
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.6 1.3
