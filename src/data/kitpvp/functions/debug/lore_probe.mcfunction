# 一次性探针：分别试 clear / swift_3，把 executor 的成功返回值和 Lore 行数打出来
tellraw @s {"text":"[攻速探针] 拿好金剑，开始","color":"gray"}
execute store success score #lp_clear kitpvp.game run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute store success score #lp_set kitpvp.game run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_3
execute store result score #lp_len kitpvp.game run data get entity @s SelectedItem.display.Lore
tellraw @s [{"text":"clear=","color":"gray"},{"score":{"name":"#lp_clear","objective":"kitpvp.game"}},{"text":" set=","color":"gray"},{"score":{"name":"#lp_set","objective":"kitpvp.game"}},{"text":" lore=","color":"gray"},{"score":{"name":"#lp_len","objective":"kitpvp.game"}}]
execute if data entity @s SelectedItem.display.Lore run tellraw @s {"text":"Lore 存在","color":"green"}
execute unless data entity @s SelectedItem.display.Lore run tellraw @s {"text":"Lore 不存在","color":"red"}
