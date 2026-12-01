# 每刻：按手持状态重挂属性 → 累加统一进度（千分之一级）→ 到 100% 升级 → 每 2 秒音画
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b001
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b003
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-00000000b002
execute if data entity @s SelectedItem{id:"minecraft:book"} run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-00000000b001 "kitpvp.book_main_slow" -0.35 multiply_base
execute if data entity @s SelectedItem{id:"minecraft:book"} run attribute @s minecraft:generic.attack_damage modifier add 00000000-0000-0000-0000-00000000b002 "kitpvp.book_main_dmg" 1 add
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run attribute @s minecraft:generic.movement_speed modifier add 00000000-0000-0000-0000-00000000b003 "kitpvp.book_off_slow" -0.10 multiply_base

# 本刻周期（刻）：主手 6 格有人 300 / 14 格 500 / 其余 800；副手 ×2
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players set @s kitpvp.bk_th 800
execute if data entity @s SelectedItem{id:"minecraft:book"} if entity @a[distance=0.5..14,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 500
execute if data entity @s SelectedItem{id:"minecraft:book"} if entity @a[distance=0.5..6,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 300
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_th 1600
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if entity @a[distance=0.5..14,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 1000
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if entity @a[distance=0.5..6,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] run scoreboard players set @s kitpvp.bk_th 600

# 统一进度：每刻加 100000/周期（周期长 → 加得少 → 涨得慢）；放下书只是暂停，不清零
scoreboard players set #bk_inc kitpvp.game 100000
scoreboard players operation #bk_inc kitpvp.game /= @s kitpvp.bk_th
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players operation @s kitpvp.bk_acc += #bk_inc kitpvp.game
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players operation @s kitpvp.bk_acc += #bk_inc kitpvp.game

# 开局半级补偿：第一次拿书时进度直接给 50%
execute if score @s kitpvp.bk_half matches 1 if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players set @s kitpvp.bk_acc 50000
execute if score @s kitpvp.bk_half matches 1 if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players set @s kitpvp.bk_half 0
execute if score @s kitpvp.bk_half matches 1 unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_acc 50000
execute if score @s kitpvp.bk_half matches 1 unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_half 0

# 到 100% 升级（只在拿着书时结算）
execute if data entity @s SelectedItem{id:"minecraft:book"} if score @s kitpvp.bk_acc matches 100000.. run function kitpvp:skill/book15/levelup
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] if score @s kitpvp.bk_acc matches 100000.. run function kitpvp:skill/book15/levelup

# 每 2 秒音画：只在拿着书时计时；放下就静默归零
execute if data entity @s SelectedItem{id:"minecraft:book"} run scoreboard players add @s kitpvp.bk_sfx 1
execute unless data entity @s SelectedItem{id:"minecraft:book"} if data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players add @s kitpvp.bk_sfx 1
execute unless data entity @s SelectedItem{id:"minecraft:book"} unless data entity @s Inventory[{Slot:-106b,id:"minecraft:book"}] run scoreboard players set @s kitpvp.bk_sfx 0
execute if score @s kitpvp.bk_sfx matches 40.. run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.7 1.2
execute if score @s kitpvp.bk_sfx matches 40.. run particle minecraft:enchant ~ ~1 ~ 0.4 0.6 0.4 0.2 8
execute if score @s kitpvp.bk_sfx matches 40.. if data entity @s SelectedItem{id:"minecraft:book"} run effect give @s minecraft:regeneration 1 0 true
execute if score @s kitpvp.bk_sfx matches 40.. run scoreboard players set @s kitpvp.bk_sfx 0
# 排队的剑附魔：主手拿着金剑就补
function kitpvp:skill/book15/sw_pending_apply
