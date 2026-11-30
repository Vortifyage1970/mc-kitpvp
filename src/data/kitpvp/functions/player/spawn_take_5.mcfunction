# 选中第 5 个出生点（14 格内无敌）：落过去、把槽位改成它、标记已选
scoreboard players set @s kitpvp.spawn_slot 5
execute at @e[tag=kitpvp.spawn_anchor.5,limit=1] run tp @s ~ ~ ~
scoreboard players set #sp kitpvp.game 1
