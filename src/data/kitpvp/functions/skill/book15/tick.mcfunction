# 每刻：按手持状态重挂属性 → 累计进度（双手都算，放下只是暂停不清零）→ 到点升级 → 每 2 秒音画
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b001
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b003
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-00000000b002
execute if data entity @s SelectedItem{id:"minecraft:book"} run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-00000000b001 "kitpvp.book_main_slow" -0.35 multiply_base
execute if data entity @s SelectedItem{id:"minecraft:book"} run attribute @s minecraft:generic.attack_damage modifier add 00000000-0000-0000-0000-00000000b002 "kitpvp.book_main_dmg" 1 add
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-00000000b003 "kitpvp.book_off_slow" -0.10 multiply_base

# 进度只在拿着书时累加；放下只是暂停，**不清零**（否则切手时 HUD 会掉回 0）
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players add @s kitpvp.bk_acc 1
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players add @s kitpvp.bk_acc 1

# 本刻的周期（刻）写到**玩家自己**的 bk_th（原先是全局 #bk_th，两个附魔师会互相覆盖）
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players set @s kitpvp.bk_th 800
execute if data entity @s SelectedItem{id:"minecraft:book"} if entity @a[distance=0.5..14,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 500
execute if data entity @s SelectedItem{id:"minecraft:book"} if entity @a[distance=0.5..6,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 300
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_th 1600
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if entity @a[distance=0.5..14,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 1000
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if entity @a[distance=0.5..6,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 600

# 开局半级补偿：首个「拿着书」的 tick 把进度预置为 周期/2
execute if score @s kitpvp.bk_half matches 1 if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players operation @s kitpvp.bk_acc = @s kitpvp.bk_th
execute if score @s kitpvp.bk_half matches 1 if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players operation @s kitpvp.bk_acc /= #bk_two kitpvp.game
execute if score @s kitpvp.bk_half matches 1 if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players set @s kitpvp.bk_half 0
execute if score @s kitpvp.bk_half matches 1 unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players operation @s kitpvp.bk_acc = @s kitpvp.bk_th
execute if score @s kitpvp.bk_half matches 1 unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players operation @s kitpvp.bk_acc /= #bk_two kitpvp.game
execute if score @s kitpvp.bk_half matches 1 unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_half 0

# 只有拿着书才升级（不拿书时进度保留但不再推进/结算，否则收起书也会一路升级）
execute if data entity @s SelectedItem{id:"minecraft:book"} if score @s kitpvp.bk_acc >= @s kitpvp.bk_th run function kitpvp:skill/book15/levelup
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if score @s kitpvp.bk_acc >= @s kitpvp.bk_th run function kitpvp:skill/book15/levelup

# 每 2 秒音画：只在拿着书时计时；放下就静默归零（不再每刻触发播报）
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players add @s kitpvp.bk_sfx 1
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players add @s kitpvp.bk_sfx 1
execute unless data entity @s SelectedItem{id:"minecraft:book"} unless data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_sfx 0
execute if score @s kitpvp.bk_sfx matches 40.. run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.7 1.2
execute if score @s kitpvp.bk_sfx matches 40.. run particle minecraft:enchant ~ ~1 ~ 0.4 0.6 0.4 0.2 8
execute if score @s kitpvp.bk_sfx matches 40.. if data entity @s SelectedItem{id:"minecraft:book"} run effect give @s minecraft:regeneration 2 0 true
execute if score @s kitpvp.bk_sfx matches 40.. run scoreboard players set @s kitpvp.bk_sfx 0
