# 高音过载 FX_E 14/20
execute as @p at @s run playsound minecraft:block.note_block.cow_bell master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.39 0.39 0.39 0.27 24 force
schedule function kitpvp:debug/fx_e_15 1t replace
