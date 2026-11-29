# 剑 · 攻速 +1 层：把攻速写进剑自己的 AttributeModifiers（这样提示里攻击力 +3 和攻速两行都在）
# Amount 必须是 double（-2.2d）；写成 float（-2.2f）会让整张属性表判废，攻击力那行也跟着消失
# 只改既有的 attack_speed 那条；整表缺失时才重建两条
scoreboard players operation #asp_old kitpvp.game = @s kitpvp.ench_aspd
scoreboard players add @s kitpvp.ench_aspd 1
execute if score @s kitpvp.ench_aspd matches 13.. run scoreboard players set @s kitpvp.ench_aspd 12
execute as @s at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["kitpvp.aspd_bench"],Invisible:1b,NoGravity:1b,Invulnerable:1b}
item replace entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] armor.head from entity @s weapon.mainhand
execute unless data entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers set value [{AttributeName:"minecraft:generic.attack_damage",Amount:3.0d,Operation:0,UUID:[I;1200001,1,1,1],Slot:"mainhand"},{AttributeName:"minecraft:generic.attack_speed",Amount:-2.4d,Operation:0,UUID:[I;1200001,2,1,1],Slot:"mainhand"}]
execute if score @s kitpvp.ench_aspd matches 0 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -2.4d
execute if score @s kitpvp.ench_aspd matches 1 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -2.2d
execute if score @s kitpvp.ench_aspd matches 2 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -2.0d
execute if score @s kitpvp.ench_aspd matches 3 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -1.8d
execute if score @s kitpvp.ench_aspd matches 4 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -1.6d
execute if score @s kitpvp.ench_aspd matches 5 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -1.4d
execute if score @s kitpvp.ench_aspd matches 6 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -1.2d
execute if score @s kitpvp.ench_aspd matches 7 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -1.0d
execute if score @s kitpvp.ench_aspd matches 8 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -0.8d
execute if score @s kitpvp.ench_aspd matches 9 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -0.6d
execute if score @s kitpvp.ench_aspd matches 10 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -0.4d
execute if score @s kitpvp.ench_aspd matches 11 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value -0.2d
execute if score @s kitpvp.ench_aspd matches 12 run data modify entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount set value 0.0d
item replace entity @s weapon.mainhand from entity @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest] armor.head
kill @e[tag=kitpvp.aspd_bench,limit=1,sort=nearest]
execute unless score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速 ","color":"gray"},{"text":"+0.2","color":"green"},{"text":" → ","color":"dark_gray"},{"score":{"name":"@s","objective":"kitpvp.ench_aspd"}},{"text":" 层","color":"white"}]
execute if score #asp_old kitpvp.game matches 12.. run tellraw @s [{"text":"\n[附魔] ","color":"light_purple"},{"text":"剑 · 攻速已满（12 层）","color":"gray"}]
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.3 1.6
particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.1 8
function kitpvp:skill/enchanter/speed_readout
