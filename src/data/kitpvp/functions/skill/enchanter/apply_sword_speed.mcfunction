# 剑 · 攻速 +1 层：改的是【剑自己】的 AttributeModifiers（金剑默认 attack_speed -2.4 = 1.6 攻速）
# 每层把那条修饰符加 0.2：-2.2 / -2.0 / … / 0.0，也就是 1.8 / 2.0 / … / 4.0。
# 玩家 NBT 不能直接改，所以用一次性盔甲架当手术台；每次只有一个架子，召出来立刻用掉再杀掉。
# 旧版本把攻速挂在玩家身上（uuid …c1..cc），这里顺手摘掉，避免和剑上的叠加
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
scoreboard players operation #asp_old kitpvp.game = @s kitpvp.ench_aspd
scoreboard players add @s kitpvp.ench_aspd 1
execute if score @s kitpvp.ench_aspd matches 13.. run scoreboard players set @s kitpvp.ench_aspd 12
kill @e[tag=kitpvp.asp_bench]
summon minecraft:armor_stand ~ ~ ~ {Tags:["kitpvp.asp_bench"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
item replace entity @e[tag=kitpvp.asp_bench,limit=1,sort=nearest] armor.head from entity @s weapon.mainhand
execute if score @s kitpvp.ench_aspd matches 1 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -2.2f
execute if score @s kitpvp.ench_aspd matches 2 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -2.0f
execute if score @s kitpvp.ench_aspd matches 3 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.8f
execute if score @s kitpvp.ench_aspd matches 4 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.6f
execute if score @s kitpvp.ench_aspd matches 5 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.4f
execute if score @s kitpvp.ench_aspd matches 6 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.2f
execute if score @s kitpvp.ench_aspd matches 7 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.0f
execute if score @s kitpvp.ench_aspd matches 8 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.8f
execute if score @s kitpvp.ench_aspd matches 9 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.6f
execute if score @s kitpvp.ench_aspd matches 10 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.4f
execute if score @s kitpvp.ench_aspd matches 11 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.2f
execute if score @s kitpvp.ench_aspd matches 12 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value 0.0f
item replace entity @s weapon.mainhand from entity @e[tag=kitpvp.asp_bench,limit=1,sort=nearest] armor.head
kill @e[tag=kitpvp.asp_bench]
execute unless score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速 ","color":"gray"},{"text":"+0.2","color":"green"},{"text":" → ","color":"dark_gray"},{"score":{"name":"@s","objective":"kitpvp.ench_aspd"}},{"text":" 层","color":"white"}]
execute if score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速已满（12 层）","color":"gray"}]
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.3 1.6
particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.1 8
