# 先按旧槽解绑，再清编号。保留职业、战绩和其他技能状态。
execute if score @s kitpvp.burger_slot matches 1..8 run function kitpvp:player/unbind_burger
scoreboard players set @s kitpvp.burger_slot 0
execute if score @s kitpvp.ench_slot matches 1..8 run function kitpvp:player/unbind_ench
scoreboard players set @s kitpvp.ench_slot 0
execute if score @s kitpvp.bk_slot matches 1..8 run function kitpvp:player/unbind_bk
scoreboard players set @s kitpvp.bk_slot 0
