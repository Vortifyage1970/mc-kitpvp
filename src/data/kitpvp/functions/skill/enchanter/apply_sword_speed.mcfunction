# 剑 上的「攻速」+1 层
# 实际效果：给玩家挂攻击速度修饰符（每层 +0.2，12 层封顶 4.0）
# 显示：用 item_modifier 把剑的 Lore 换成累计增量（+0.2 … +2.4），原子操作，不碰临时盔甲架
scoreboard players operation #asp_old kitpvp.game = @s kitpvp.ench_aspd
scoreboard players add @s kitpvp.ench_aspd 1
execute if score @s kitpvp.ench_aspd matches 13.. run scoreboard players set @s kitpvp.ench_aspd 12
execute if score #asp_old kitpvp.game matches 0 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c1 "kitpvp.swift_1" 0.2 add
execute if score #asp_old kitpvp.game matches 1 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c2 "kitpvp.swift_2" 0.2 add
execute if score #asp_old kitpvp.game matches 2 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c3 "kitpvp.swift_3" 0.2 add
execute if score #asp_old kitpvp.game matches 3 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c4 "kitpvp.swift_4" 0.2 add
execute if score #asp_old kitpvp.game matches 4 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c5 "kitpvp.swift_5" 0.2 add
execute if score #asp_old kitpvp.game matches 5 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c6 "kitpvp.swift_6" 0.2 add
execute if score #asp_old kitpvp.game matches 6 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c7 "kitpvp.swift_7" 0.2 add
execute if score #asp_old kitpvp.game matches 7 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c8 "kitpvp.swift_8" 0.2 add
execute if score #asp_old kitpvp.game matches 8 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c9 "kitpvp.swift_9" 0.2 add
execute if score #asp_old kitpvp.game matches 9 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000ca "kitpvp.swift_10" 0.2 add
execute if score #asp_old kitpvp.game matches 10 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000cb "kitpvp.swift_11" 0.2 add
execute if score #asp_old kitpvp.game matches 11 run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000cc "kitpvp.swift_12" 0.2 add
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
execute unless score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速 ","color":"gray"},{"text":"+0.2","color":"green"},{"text":" → ","color":"dark_gray"},{"score":{"name":"@s","objective":"kitpvp.ench_aspd"}},{"text":" 层","color":"white"}]
execute if score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速已满（12 层）","color":"gray"}]
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.3 1.6
particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.1 8
