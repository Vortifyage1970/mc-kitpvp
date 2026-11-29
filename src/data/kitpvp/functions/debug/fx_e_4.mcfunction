# 高音过载 FX_E 4/20
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:entity.cat.purr master @s ~ ~ ~ 0.9 1.8 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.35 0.35 0.35 0.2 12 force
schedule function kitpvp:debug/fx_e_5 1t replace
