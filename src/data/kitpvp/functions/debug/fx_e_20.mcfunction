# 过载演出 FX_E 第 20/20 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run particle minecraft:wax_on ~ ~1 ~ 0.36 0.36 0.36 0.27 17 force
execute as @p at @s run title @s actionbar {"text":"▓▒*$*▓","color":"gold"}
execute as @p at @s run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1.0 1.2 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1.0 1.8 1
execute as @p at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.8 0.8 0.8 0.5 60 force
execute as @p at @s run particle minecraft:flash ~ ~1 ~ 0.1 0.1 0.1 0.1 1 force
execute as @p at @s run title @s title {"text":"＼ 开 奖 ／","color":"gold","bold":true}
execute as @p at @s run title @s times 0 14 6
execute as @p at @s run particle minecraft:firework ~ ~1.2 ~ 1.2 0.8 1.2 0.15 60 force
execute as @p at @s run playsound minecraft:entity.firework_rocket.blast master @s ~ ~ ~ 1.0 1.2 1
