# 爆奖：每刻都在喷
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.59 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:totem_of_undying ~ ~1 ~ 1.2 1.2 1.2 0.9 30 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:firework ~ ~1 ~ 1.6 1.6 1.6 0.4 20 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 1.4 1.4 1.4 0.7 25 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:enchant ~ ~1 ~ 1.4 1.4 1.4 0.6 25 force
execute if score #fx_m kitpvp.game matches 0 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_win_a
execute if score #fx_m kitpvp.game matches 1 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_win_b
