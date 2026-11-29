# 剑 · 攻速 +1 层：改【剑自己】的 AttributeModifiers（金剑默认 attack_speed -2.4 = 1.6 攻速）
# 每层把那条修饰符加 0.2：-2.2 / -2.0 / … / 0.0，也就是 1.8 / 2.0 / … / 4.0。
# 数值一律写 double（-1.8d）；写成 float 会让整张属性表解析失败，物品提示就只剩「无法破坏」。
scoreboard players operation #asp_old kitpvp.game = @s kitpvp.ench_aspd
scoreboard players add @s kitpvp.ench_aspd 1
execute if score @s kitpvp.ench_aspd matches 13.. run scoreboard players set @s kitpvp.ench_aspd 12
kill @e[tag=kitpvp.asp_bench]
summon minecraft:armor_stand ~ ~ ~ {Tags:["kitpvp.asp_bench"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
item replace entity @e[tag=kitpvp.asp_bench,limit=1,sort=nearest] armor.head from entity @s weapon.mainhand
# 修一次：属性表如果被写坏/被清掉，先把「攻击力 +3」和「攻速 -2.4」这两条补回去
execute unless data entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_damage"}] run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers append value {Amount:3.0d,Operation:0,UUID:[I;-1199990001,0,0,0],AttributeName:"minecraft:generic.attack_damage",Slot:"mainhand"}
execute unless data entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}] run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers append value {Amount:-2.4d,Operation:0,UUID:[I;-1199990002,0,0,0],AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}
execute if score @s kitpvp.ench_aspd matches 1 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -2.2d
execute if score @s kitpvp.ench_aspd matches 2 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -2.0d
execute if score @s kitpvp.ench_aspd matches 3 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.8d
execute if score @s kitpvp.ench_aspd matches 4 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.6d
execute if score @s kitpvp.ench_aspd matches 5 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.4d
execute if score @s kitpvp.ench_aspd matches 6 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.2d
execute if score @s kitpvp.ench_aspd matches 7 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -1.0d
execute if score @s kitpvp.ench_aspd matches 8 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.8d
execute if score @s kitpvp.ench_aspd matches 9 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.6d
execute if score @s kitpvp.ench_aspd matches 10 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.4d
execute if score @s kitpvp.ench_aspd matches 11 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value -0.2d
execute if score @s kitpvp.ench_aspd matches 12 run data modify entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount set value 0.0d
item replace entity @s weapon.mainhand from entity @e[tag=kitpvp.asp_bench,limit=1,sort=nearest] armor.head
kill @e[tag=kitpvp.asp_bench]
execute unless score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速 ","color":"gray"},{"text":"+0.2","color":"green"},{"text":" → ","color":"dark_gray"},{"score":{"name":"@s","objective":"kitpvp.ench_aspd"}},{"text":" 层","color":"white"}]
execute if score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速已满（12 层）","color":"gray"}]
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.3 1.6
particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.1 8
