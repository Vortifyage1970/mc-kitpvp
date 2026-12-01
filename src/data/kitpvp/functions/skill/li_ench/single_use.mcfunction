# 单抽蛋被用掉：推进快照、清骆驼；**冷却好了才抽**，冷却中只提示不抽，蛋照样退还
scoreboard players operation @s kitpvp.li_single_last = @s kitpvp.li_single_used
execute at @s run kill @e[type=minecraft:camel,distance=..8]
execute if score @s kitpvp.li_single_cd matches ..0 run function kitpvp:skill/li_ench/single_draw
execute if score @s kitpvp.li_single_cd matches 1.. run title @s actionbar [{"text":"单抽冷却 ","color":"gray"},{"score":{"name":"@s","objective":"kitpvp.li_single_cd"}},{"text":" 刻","color":"gray"}]
give @s minecraft:camel_spawn_egg{EntityTag:{Silent:1b,NoAI:1b,NoGravity:1b,Invulnerable:1b,PersistenceRequired:1b},KitLiSingle:1b,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}],display:{Name:'{"text":"单抽","color":"light_purple","italic":false}',Lore:['{"text":"右键：受 3 点伤害抽一次（冷却 1 秒）","color":"gray","italic":false}']}} 1
