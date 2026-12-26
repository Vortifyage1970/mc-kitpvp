execute if score @s kitpvp.bump matches 1.. run scoreboard players remove @s kitpvp.bump 1
execute unless predicate kitpvp:sneaking if score @s kitpvp.momentum matches 1.. run function kitpvp:skill/otto/release
execute if predicate kitpvp:sneaking run function kitpvp:skill/otto/charge
scoreboard players set @s kitpvp.sneak4 0
execute if score @s kitpvp.cast4 matches 1.. if entity @s[nbt={SelectedItem:{tag:{wolfRod:1b}}}] if score @s kitpvp.wolves matches 1.. run function kitpvp:skill/otto/wolves
scoreboard players set @s kitpvp.cast4 0
title @s actionbar [{"text": "蓄速 "}, {"score": {"name": "@s", "objective": "kitpvp.momentum"}}, {"text": "/400   三狼 "}, {"score": {"name": "@s", "objective": "kitpvp.wolves"}}]
