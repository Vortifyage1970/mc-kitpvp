# 第 1 列停下
execute as @p at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ 0.6 1.0 1
execute as @p at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 0.5 0.9 1
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.8 0.67 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 1.1 1.1 1.1 0.5 70 force
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 1.1 1.1 1.1 0.4 60 force
execute as @p at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.1 0.1 0.1 0.1 1 force
