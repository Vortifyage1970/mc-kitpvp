# 分一条 bk 专属槽（1..8）：抢占第一个没被别的 kit15 玩家占用的槽
scoreboard players set @s kitpvp.bk_slot 0
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=1},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 1
execute if score @s kitpvp.bk_slot matches 0 unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=2},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 2
execute if score @s kitpvp.bk_slot matches 0 unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=3},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 3
execute if score @s kitpvp.bk_slot matches 0 unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=4},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 4
execute if score @s kitpvp.bk_slot matches 0 unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=5},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 5
execute if score @s kitpvp.bk_slot matches 0 unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=6},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 6
execute if score @s kitpvp.bk_slot matches 0 unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=7},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 7
execute if score @s kitpvp.bk_slot matches 0 unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=8},tag=!kitpvp.spectator] run scoreboard players set @s kitpvp.bk_slot 8
execute if score @s kitpvp.bk_slot matches 0 run scoreboard players set @s kitpvp.bk_slot 1
