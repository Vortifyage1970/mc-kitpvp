# 过载演出 FX_G 第 9/24 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1.0 1.26 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.46 0.46 0.46 0.27 10 force
execute as @p at @s run title @s actionbar {"text":"@@@*#@%&▓$","color":"light_purple"}
schedule function kitpvp:debug/fx_g_10 1t replace
