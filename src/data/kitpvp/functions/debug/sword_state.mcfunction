# 只读自检：把主手那件的关键数字打成聊天栏（全部走 store，不依赖 sendCommandFeedback）
execute store success score #ss_sword kitpvp.game run data get entity @s Inventory[{Slot:-106b}]{id:"minecraft:golden_sword"}
execute store result score #ss_attrs kitpvp.game run data get entity @s Inventory[{Slot:-106b}].tag.AttributeModifiers
execute store result score #ss_ench kitpvp.game run data get entity @s Inventory[{Slot:-106b}].tag.Enchantments
execute store result score #ss_aspd kitpvp.game run scoreboard players get @s kitpvp.ench_aspd
tellraw @s [{"text":"[剑] 主手是金剑=","color":"gray"},{"score":{"name":"#ss_sword","objective":"kitpvp.game"}},{"text":" 属性条数=","color":"gray"},{"score":{"name":"#ss_attrs","objective":"kitpvp.game"}},{"text":" 附魔条数=","color":"gray"},{"score":{"name":"#ss_ench","objective":"kitpvp.game"}},{"text":" 攻速层数=","color":"gray"},{"score":{"name":"#ss_aspd","objective":"kitpvp.game"}}]
