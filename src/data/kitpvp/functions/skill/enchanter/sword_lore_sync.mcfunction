# 以 ench_aspd 为准，把剑的「攻击速度」行重写成唯一的一行（先清空再写，幂等）
# 由 tick 每秒调用一次，每次强化时也会走 apply_sword_speed 的即时写入
execute if score @s kitpvp.ench_aspd matches 1 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 1 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_1
execute if score @s kitpvp.ench_aspd matches 2 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 2 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_2
execute if score @s kitpvp.ench_aspd matches 3 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 3 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_3
execute if score @s kitpvp.ench_aspd matches 4 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 4 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_4
execute if score @s kitpvp.ench_aspd matches 5 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 5 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_5
execute if score @s kitpvp.ench_aspd matches 6 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 6 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_6
execute if score @s kitpvp.ench_aspd matches 7 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 7 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_7
execute if score @s kitpvp.ench_aspd matches 8 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 8 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_8
execute if score @s kitpvp.ench_aspd matches 9 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 9 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_9
execute if score @s kitpvp.ench_aspd matches 10 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 10 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_10
execute if score @s kitpvp.ench_aspd matches 11 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 11 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_11
execute if score @s kitpvp.ench_aspd matches 12 run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute if score @s kitpvp.ench_aspd matches 12 run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_12
