# 每刻：按手持状态重挂属性 → 累计升级进度 → 到点升级 → 每 2 秒音画
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b001
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b003
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-00000000b002
execute if data entity @s SelectedItem{id:"minecraft:book"} run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-00000000b001 "kitpvp.book_main_slow" -0.35 multiply_base
execute if data entity @s SelectedItem{id:"minecraft:book"} run attribute @s minecraft:generic.attack_damage modifier add 00000000-0000-0000-0000-00000000b002 "kitpvp.book_main_dmg" 1 add
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-00000000b003 "kitpvp.book_off_slow" -0.10 multiply_base

# 只有拿着书才累计；放下就清零（下次拿起来从头，但"半级"补偿只在开局给一次）
execute unless data entity @s SelectedItem{id:"minecraft:book"} unless data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_acc 0
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players add @s kitpvp.bk_acc 1
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players add @s kitpvp.bk_acc 1

# 周期（刻）：主手 6 格有人 300 / 14 格有人 500 / 其余 800；副手 ×2
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players set #bk_th kitpvp.game 800
execute if data entity @s SelectedItem{id:"minecraft:book"} if entity @a[distance=0.5..14,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set #bk_th kitpvp.game 500
execute if data entity @s SelectedItem{id:"minecraft:book"} if entity @a[distance=0.5..6,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set #bk_th kitpvp.game 300
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set #bk_th kitpvp.game 1600
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if entity @a[distance=0.5..14,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set #bk_th kitpvp.game 1000
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if entity @a[distance=0.5..6,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set #bk_th kitpvp.game 600

execute unless data entity @s SelectedItem{id:"minecraft:book"} unless data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set #bk_th kitpvp.game 800
execute if score @s kitpvp.bk_half matches 1 run scoreboard players operation @s kitpvp.bk_acc = #bk_th kitpvp.game
execute if score @s kitpvp.bk_half matches 1 run scoreboard players operation @s kitpvp.bk_acc /= #bk_two kitpvp.game
execute if score @s kitpvp.bk_half matches 1 run scoreboard players set @s kitpvp.bk_half 0
execute if score @s kitpvp.bk_acc >= #bk_th kitpvp.game run function kitpvp:skill/book15/levelup

# 每 2 秒：音效 + 粒子（主副手都有）；主手额外 2 秒生命恢复 I
scoreboard players add @s kitpvp.bk_sfx 1
execute unless data entity @s SelectedItem{id:"minecraft:book"} unless data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_sfx 0
execute if score @s kitpvp.bk_sfx matches 40.. run scoreboard players set @s kitpvp.bk_sfx 0
execute if score @s kitpvp.bk_sfx matches 0 run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.7 1.2
execute if score @s kitpvp.bk_sfx matches 0 run particle minecraft:enchant ~ ~1 ~ 0.4 0.6 0.4 0.2 8
execute if score @s kitpvp.bk_sfx matches 0 if data entity @s SelectedItem{id:"minecraft:book"} run effect give @s minecraft:regeneration 2 0 true
