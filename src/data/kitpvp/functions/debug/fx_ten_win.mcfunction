# 爆奖：每刻都在喷
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.59 1
execute as @p at @s run particle minecraft:totem_of_undying ~ ~1 ~ 1.2 1.2 1.2 0.9 60 force
execute as @p at @s run particle minecraft:firework ~ ~1 ~ 1.6 1.6 1.6 0.4 40 force
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 1.4 1.4 1.4 0.7 50 force
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 1.4 1.4 1.4 0.6 50 force
execute if score #fx_m kitpvp.game matches 0 run function kitpvp:debug/fx_ten_win_a
execute if score #fx_m kitpvp.game matches 1 run function kitpvp:debug/fx_ten_win_b
