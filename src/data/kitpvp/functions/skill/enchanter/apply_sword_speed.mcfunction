# 剑 上的「攻速」+1 层：直接改写这把剑自己的 AttributeModifiers（提示里的数字也会跟着变）
# 金剑默认：攻击伤害 +3.0（4 伤）、攻击速度 -2.4（1.6）；每层把攻速那一项加 0.2，12 层到 0.0（4.0）
scoreboard players add @s kitpvp.ench_aspd 1
execute if score @s kitpvp.ench_aspd matches 13.. run scoreboard players set @s kitpvp.ench_aspd 12
kill @e[tag=kitpvp.ench_bench]
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["kitpvp.ench_bench"],Invisible:1b,NoGravity:1b,Invulnerable:1b}
item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s weapon.mainhand
execute unless data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag set value {}
execute unless data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers set value [{AttributeName:"generic.attack_damage",Name:"minecraft:base_attack_damage",Amount:3.0d,Operation:0,UUID:[I;1,0,0,1],Slot:"mainhand"},{AttributeName:"generic.attack_speed",Name:"minecraft:base_attack_speed",Amount:-2.4d,Operation:0,UUID:[I;1,0,0,2],Slot:"mainhand"}]
execute if score @s kitpvp.ench_aspd matches 1 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -2.2d
execute if score @s kitpvp.ench_aspd matches 2 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -2.0d
execute if score @s kitpvp.ench_aspd matches 3 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -1.8d
execute if score @s kitpvp.ench_aspd matches 4 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -1.6d
execute if score @s kitpvp.ench_aspd matches 5 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -1.4d
execute if score @s kitpvp.ench_aspd matches 6 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -1.2d
execute if score @s kitpvp.ench_aspd matches 7 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -1.0d
execute if score @s kitpvp.ench_aspd matches 8 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -0.8d
execute if score @s kitpvp.ench_aspd matches 9 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -0.6d
execute if score @s kitpvp.ench_aspd matches 10 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -0.4d
execute if score @s kitpvp.ench_aspd matches 11 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value -0.2d
execute if score @s kitpvp.ench_aspd matches 12 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"generic.attack_speed"}].Amount set value 0.0d
item replace entity @s weapon.mainhand from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
kill @e[tag=kitpvp.ench_bench]
execute unless score @s kitpvp.ench_aspd matches 12 run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速 ","color":"gray"},{"text":"+0.2","color":"green"},{"text":" → ","color":"dark_gray"},{"score":{"name":"@s","objective":"kitpvp.ench_aspd"}},{"text":" 层","color":"white"}]
execute if score @s kitpvp.ench_aspd matches 12 run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速已满（12 层，4.0）","color":"gray"}]
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.3 1.6
particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.1 8
