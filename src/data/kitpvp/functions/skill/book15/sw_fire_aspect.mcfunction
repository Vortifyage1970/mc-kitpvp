# 剑附魔：在背包里找带 KitEnch 的金剑，直接改它的 Enchantments（不搬物品、不限格子）
# fire_aspect +1 级（上限 12）
scoreboard players set #sw_ok kitpvp.game 0
execute if data entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}] run scoreboard players set #sw_ok kitpvp.game 1
execute if score #sw_ok kitpvp.game matches 0 run title @s actionbar {"text":"剑不在了：这一发剑附魔作废","color":"red"}
execute if score #sw_ok kitpvp.game matches 1 unless data entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments set value []
execute if score #sw_ok kitpvp.game matches 1 unless data entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}] run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments append value {id:"minecraft:fire_aspect",lvl:0s}
execute if score #sw_ok kitpvp.game matches 1 store result score #ench_lv kitpvp.game run data get entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl
execute if score #sw_ok kitpvp.game matches 1 run scoreboard players add #ench_lv kitpvp.game 1
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 1 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 1s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 2 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 2s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 3 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 3s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 4 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 4s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 5 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 5s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 6 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 6s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 7 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 7s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 8 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 8s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 9 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 9s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 10 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 10s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 11 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 11s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 12 run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 12s
execute if score #sw_ok kitpvp.game matches 1 if score #ench_lv kitpvp.game matches 12.. run data modify entity @s Inventory[{id:"minecraft:golden_sword",tag:{KitEnch:1b}}].tag.Enchantments[{id:"minecraft:fire_aspect"}].lvl set value 12s
execute if score #sw_ok kitpvp.game matches 1 run scoreboard players operation @s kitpvp.ench_lv = #ench_lv kitpvp.game
execute if score #sw_ok kitpvp.game matches 1 run tellraw @s [{"text":"[附魔] ","color":"light_purple"},{"text":"剑 · fire_aspect ","color":"gray"},{"text":"+1","color":"green"},{"text":" → ","color":"dark_gray"},{"score":{"name":"@s","objective":"kitpvp.ench_lv"}},{"text":" 级","color":"white"}]
execute if score #sw_ok kitpvp.game matches 1 run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.35 1.8
execute if score #sw_ok kitpvp.game matches 1 run particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.1 10
execute if score #sw_ok kitpvp.game matches 1 run function kitpvp:skill/book15/sw_sync
