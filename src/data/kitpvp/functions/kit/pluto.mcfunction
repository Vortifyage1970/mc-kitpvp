# 冥王星（kit = 71）：皮革护腿 + 石剑；本体永久隐身 + 抗性提升 V；机制照抄金星的舔狗：一只无 AI 的鹦鹉「冥王星」当分身——它一死，本体跟着强制死亡，重生后再补一只
function kitpvp:util/clear_player

scoreboard players set @s kitpvp.kit 71
tag @s add kitpvp.selected
scoreboard players set @s kitpvp.alive 1
scoreboard players set @s kitpvp.lives 3

item replace entity @s armor.legs with minecraft:leather_leggings{Unbreakable:1b}
item replace entity @s hotbar.0 with minecraft:stone_sword{Unbreakable:1b}
item replace entity @s hotbar.1 with minecraft:cooked_beef 24

# 鹦鹉归属编号：每选一次领一个新号（同金星的 vtid），换号前先按旧号清掉那只
execute if score @s kitpvp.ptid matches 1.. run function kitpvp:skill/pluto/despawn
# 发号只用 #pet_seq。跟随、重生和清场均不得回写这个计数。
scoreboard players add #pet_seq kitpvp.game 1
scoreboard players operation @s kitpvp.ptid = #pet_seq kitpvp.game
scoreboard players set @s kitpvp.parrot_miss 0

function kitpvp:skill/pluto/passive
# 鹦鹉**不在这里召唤**：大厅里没有它。开局由 game/start_impl → skill/pluto/enter_map 生成，；全程只有这一个生成点（2026-11-28 改）。大厅里反复"丢了就补"会制造；实体不存在的空窗，观测者看到的就是"鸟突然没了"。

tellraw @s [{"text":"已选择 ","color":"gray"},{"text":"冥王星","color":"dark_blue","bold":true}]
execute at @s run playsound minecraft:entity.parrot.ambient master @s ~ ~ ~ 0.55 1.2
