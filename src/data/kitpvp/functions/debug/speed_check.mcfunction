# 攻速链路自检：把主手剑复制到临时架子，读它 attack_speed 那条修饰符的 Amount（×10 取整打印）
tellraw @s {"text":"[攻速自检] 拿好金剑","color":"gray"}
execute store result score #sc_lv kitpvp.game run scoreboard players get @s kitpvp.ench_aspd
tellraw @s [{"text":"层数 ench_aspd=","color":"gray"},{"score":{"name":"#sc_lv","objective":"kitpvp.game"}}]
kill @e[tag=kitpvp.asp_bench]
summon minecraft:armor_stand ~ ~ ~ {Tags:["kitpvp.asp_bench"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
item replace entity @e[tag=kitpvp.asp_bench,limit=1,sort=nearest] armor.head from entity @s weapon.mainhand
execute store success score #sc_copy kitpvp.game run item replace entity @e[tag=kitpvp.asp_bench,limit=1,sort=nearest] armor.head from entity @s weapon.mainhand
execute store result score #sc_amt kitpvp.game run data get entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed",Slot:"mainhand"}].Amount 10
execute store result score #sc_noslot kitpvp.game run data get entity @e[tag=kitpvp.asp_bench,limit=1] ArmorItems[3].tag.AttributeModifiers[{AttributeName:"minecraft:generic.attack_speed"}].Amount 10
tellraw @s [{"text":"复制回来的 Amount×10 =","color":"gray"},{"score":{"name":"#sc_amt","objective":"kitpvp.game"}},{"text":"（忽略 Slot 匹配一点）","color":"dark_gray"}]
tellraw @s [{"text":"不带 Slot 的匹配 ×10 =","color":"gray"},{"score":{"name":"#sc_noslot","objective":"kitpvp.game"}}]
kill @e[tag=kitpvp.asp_bench]
