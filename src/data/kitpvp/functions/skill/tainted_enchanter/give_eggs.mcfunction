# clear 0 只计数，包括副手、合成栏和光标。优先处理使用事件，避免同刻先补再清。
execute store result score #li_count kitpvp.game run clear @s minecraft:camel_spawn_egg{KitLiSingle:1b} 0
execute if score #li_count kitpvp.game matches 2.. run clear @s minecraft:camel_spawn_egg{KitLiSingle:1b} 1
execute if score #li_count kitpvp.game matches 0 run function kitpvp:skill/tainted_enchanter/space
execute if score #li_count kitpvp.game matches 0 if score #li_slots kitpvp.game matches ..35 run give @s minecraft:camel_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},KitLiSingle:1b,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}],display:{Name:'{"text":"单抽","color":"light_purple","italic":false}',Lore:['{"text":"右键：受 3 点伤害抽一次","color":"gray","italic":false}','{"text":"与十连共享 1 秒冷却","color":"dark_gray","italic":false}']}}
execute store result score #li_count kitpvp.game run clear @s minecraft:panda_spawn_egg{KitLiTen:1b} 0
execute if score #li_count kitpvp.game matches 2.. run clear @s minecraft:panda_spawn_egg{KitLiTen:1b} 1
execute if score #li_count kitpvp.game matches 0 run function kitpvp:skill/tainted_enchanter/space
execute if score #li_count kitpvp.game matches 0 if score #li_slots kitpvp.game matches ..35 run give @s minecraft:panda_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},KitLiTen:1b,Enchantments:[{id:"minecraft:unbreaking",lvl:1s}],display:{Name:'{"text":"十连","color":"gold","italic":false}',Lore:['{"text":"右键：每 0.8 秒扣 2.5 点生命，连抽十次","color":"gray","italic":false}','{"text":"与单抽共享 10 秒冷却","color":"dark_gray","italic":false}']}}
