# 升 1 级：扣掉本刻周期 → 念诗（16 句随机）+ 发光 2 秒；1..9 级五件同升，10 级起随机 1 件
scoreboard players operation @s kitpvp.bk_acc -= @s kitpvp.bk_th
execute if score @s kitpvp.bk_acc matches ..-1 run scoreboard players set @s kitpvp.bk_acc 0
scoreboard players add @s kitpvp.bk_lv 1
effect give @s minecraft:glowing 2 0 true
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.6 1.4
particle minecraft:enchant ~ ~1 ~ 0.6 0.8 0.6 0.3 24
function kitpvp:skill/book15/poem
execute if score @s kitpvp.bk_lv matches ..9 run function kitpvp:skill/book15/up_all
execute if score @s kitpvp.bk_lv matches 10.. run function kitpvp:skill/book15/up_one
function kitpvp:skill/book15/name_refresh
function kitpvp:skill/book15/hud_show
