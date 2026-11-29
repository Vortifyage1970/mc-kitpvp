# 高音过载 FX_F 8/14
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 0.9 1.6 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.89 0.89 0.89 0.11 25 force
schedule function kitpvp:debug/fx_f_9 1t replace
