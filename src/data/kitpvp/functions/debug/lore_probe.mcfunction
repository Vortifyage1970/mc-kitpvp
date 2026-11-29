# 一次性探针：写一次 +0.6，然后把手上那件的完整 NBT 和 Inventory 里的 -106 槽都打出来
tellraw @s {"text":"[攻速探针] 开始（结果会打两段 NBT）","color":"gray"}
execute store success score #lp_clear kitpvp.game run item modify entity @s weapon.mainhand kitpvp:ench_speed/clear
execute store success score #lp_set kitpvp.game run item modify entity @s weapon.mainhand kitpvp:ench_speed/swift_3
execute store result score #lp_len kitpvp.game run data get entity @s SelectedItem.display.Lore
tellraw @s [{"text":"clear=","color":"gray"},{"score":{"name":"#lp_clear","objective":"kitpvp.game"}},{"text":" set=","color":"gray"},{"score":{"name":"#lp_set","objective":"kitpvp.game"}},{"text":" lore=","color":"gray"},{"score":{"name":"#lp_len","objective":"kitpvp.game"}}]
tellraw @s {"text":"-106 槽（主手）完整 NBT：","color":"yellow"}
data get entity @s Inventory[{Slot:-106b}]
