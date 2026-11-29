# 按 ench_aspd 重新挂攻速修饰符：先全摘（不存在的会报错但无副作用），再挂 N 条
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c1
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c2
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c3
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c4
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c5
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c6
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c7
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c8
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000c9
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000ca
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000cb
execute unless score @s kitpvp.ench_aspd matches ..-1 run attribute @s minecraft:generic.attack_speed modifier remove 00000000-0000-0000-0000-0000000000cc
# 留一行空注释，便于 diff
execute if score @s kitpvp.ench_aspd matches 1.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c1 "kitpvp.swift_1" 0.2 add
execute if score @s kitpvp.ench_aspd matches 2.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c2 "kitpvp.swift_2" 0.2 add
execute if score @s kitpvp.ench_aspd matches 3.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c3 "kitpvp.swift_3" 0.2 add
execute if score @s kitpvp.ench_aspd matches 4.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c4 "kitpvp.swift_4" 0.2 add
execute if score @s kitpvp.ench_aspd matches 5.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c5 "kitpvp.swift_5" 0.2 add
execute if score @s kitpvp.ench_aspd matches 6.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c6 "kitpvp.swift_6" 0.2 add
execute if score @s kitpvp.ench_aspd matches 7.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c7 "kitpvp.swift_7" 0.2 add
execute if score @s kitpvp.ench_aspd matches 8.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c8 "kitpvp.swift_8" 0.2 add
execute if score @s kitpvp.ench_aspd matches 9.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000c9 "kitpvp.swift_9" 0.2 add
execute if score @s kitpvp.ench_aspd matches 10.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000ca "kitpvp.swift_10" 0.2 add
execute if score @s kitpvp.ench_aspd matches 11.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000cb "kitpvp.swift_11" 0.2 add
execute if score @s kitpvp.ench_aspd matches 12.. run attribute @s minecraft:generic.attack_speed modifier add 00000000-0000-0000-0000-0000000000cc "kitpvp.swift_12" 0.2 add
