# 十连蛋被用掉：推进快照、清熊猫；**冷却好了才抽**，冷却中只提示不抽，蛋照样退还
scoreboard players operation @s kitpvp.li_ten_last = @s kitpvp.li_ten_used
execute at @s run kill @e[type=minecraft:panda,distance=..8]
execute if score @s kitpvp.li_ten_cd matches ..0 run function kitpvp:skill/li_ench/ten_draw
execute if score @s kitpvp.li_ten_cd matches 1.. run title @s actionbar [{"text":"十连冷却 ","color":"gray"},{"score":{"name":"@s","objective":"kitpvp.li_ten_cd"}},{"text":" 刻","color":"gray"}]
give @s minecraft:panda_spawn_egg{EntityTag:{Silent:1b,NoAI:1b,NoGravity:1b,Invulnerable:1b,PersistenceRequired:1b},KitLiTen:1b,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}],display:{Name:'{"text":"十连","color":"gold","italic":false}',Lore:['{"text":"右键：受 20 点伤害连抽十次（冷却 10 秒）","color":"gray","italic":false}']}} 1
