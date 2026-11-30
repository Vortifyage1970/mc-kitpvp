# @s = 美利坚：每次掉血掉一张「十万大刀乐」（脚边、20 刻后可捡）
summon minecraft:item ~ ~1 ~ {Tags:["kitpvp.junk_new","kitpvp.earth_capital_loot"],PickupDelay:20s,Item:{id:"minecraft:paper",Count:1b,tag:{display:{Name:'{"text":"十万大刀乐","color":"gold","italic":false}'},Enchantments:[{id:"minecraft:unbreaking",lvl:1}],kitpvp:{serial:0}}}}
execute as @e[tag=kitpvp.junk_new] at @s run function kitpvp:skill/earth/junk_serial
particle minecraft:totem_of_undying ~ ~1 ~ 0.2 0.3 0.2 0.05 8 normal
