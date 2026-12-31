# Inventory 包括副手和四件盔甲。背包满时等待空格，不把生成蛋扔在地上。
execute store result score #li_slots kitpvp.game run data get entity @s Inventory
execute if score #li_slots kitpvp.game matches 36.. if data entity @s Inventory[{Slot:-106b}] run scoreboard players remove #li_slots kitpvp.game 1
execute if score #li_slots kitpvp.game matches 36.. if data entity @s Inventory[{Slot:100b}] run scoreboard players remove #li_slots kitpvp.game 1
execute if score #li_slots kitpvp.game matches 36.. if data entity @s Inventory[{Slot:101b}] run scoreboard players remove #li_slots kitpvp.game 1
execute if score #li_slots kitpvp.game matches 36.. if data entity @s Inventory[{Slot:102b}] run scoreboard players remove #li_slots kitpvp.game 1
execute if score #li_slots kitpvp.game matches 36.. if data entity @s Inventory[{Slot:103b}] run scoreboard players remove #li_slots kitpvp.game 1
