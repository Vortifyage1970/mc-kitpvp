# 护甲附魔：弹射保护 +1（上限 12）。部位由 #ench_part 决定：1头 2胸 3腿 4靴
# 玩家 NBT 只读，所以走「临时盔甲架 + item replace」手术；台面头上就是被改的那件
kill @e[tag=kitpvp.ench_bench]
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["kitpvp.ench_bench"],Invisible:1b,NoGravity:1b,Invulnerable:1b}
execute if score #ench_part kitpvp.game matches 1 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s armor.head
execute if score #ench_part kitpvp.game matches 2 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s armor.chest
execute if score #ench_part kitpvp.game matches 3 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s armor.legs
execute if score #ench_part kitpvp.game matches 4 run item replace entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head from entity @s armor.feet
execute unless data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag set value {}
execute unless data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments set value []
execute unless data entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}] run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments append value {id:"minecraft:projectile_protection",lvl:0s}
execute store result score #ench_lv kitpvp.game run data get entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl
scoreboard players add #ench_lv kitpvp.game 1
execute if score #ench_lv kitpvp.game matches 1 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 1s
execute if score #ench_lv kitpvp.game matches 2 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 2s
execute if score #ench_lv kitpvp.game matches 3 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 3s
execute if score #ench_lv kitpvp.game matches 4 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 4s
execute if score #ench_lv kitpvp.game matches 5 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 5s
execute if score #ench_lv kitpvp.game matches 6 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 6s
execute if score #ench_lv kitpvp.game matches 7 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 7s
execute if score #ench_lv kitpvp.game matches 8 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 8s
execute if score #ench_lv kitpvp.game matches 9 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 9s
execute if score #ench_lv kitpvp.game matches 10 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 10s
execute if score #ench_lv kitpvp.game matches 11 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 11s
execute if score #ench_lv kitpvp.game matches 12 run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 12s
execute if score #ench_lv kitpvp.game matches 12.. run data modify entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] ArmorItems[3].tag.Enchantments[{id:"minecraft:projectile_protection"}].lvl set value 12s
scoreboard players operation @s kitpvp.ench_lv = #ench_lv kitpvp.game
execute if score #ench_part kitpvp.game matches 1 run item replace entity @s armor.head from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #ench_part kitpvp.game matches 2 run item replace entity @s armor.chest from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #ench_part kitpvp.game matches 3 run item replace entity @s armor.legs from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
execute if score #ench_part kitpvp.game matches 4 run item replace entity @s armor.feet from entity @e[tag=kitpvp.ench_bench,distance=..2,limit=1,sort=nearest] armor.head
kill @e[tag=kitpvp.ench_bench]
tellraw @s [{"text":"[附魔] ","color":"light_purple"},{"text":"护甲 · 弹射保护 ","color":"gray"},{"text":"+1","color":"green"},{"text":" → ","color":"dark_gray"},{"score":{"name":"@s","objective":"kitpvp.ench_lv"}},{"text":" 级","color":"white"}]
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.35 1.8
particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.1 6
