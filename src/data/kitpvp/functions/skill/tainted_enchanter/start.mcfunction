# 坐杀博徒：60 秒（1200 刻）；生命恢复 IV、速度 II（不自动抽、不给吸收）
scoreboard players set @s kitpvp.ench_domain_t 1200
scoreboard players set @s kitpvp.ench_domain_cd 1200
tag @s add kitpvp.ench_domain
effect give @s minecraft:regeneration 60 3 true
effect give @s minecraft:speed 60 1 true
# 音乐 + 歌词：先 stop 归零再 play，保证每次展开都从头播
execute as @s run function kitpvp:music/all_my_people/stop
execute as @s run function kitpvp:music/all_my_people/play
execute as @s run function kitpvp:music/all_my_people/lyric/start
tellraw @a [{"text":"◤　","color":"light_purple"},{"text":"领域展开 ・ 坐杀博徒","color":"white","bold":true},{"text":"　◢","color":"light_purple"}]
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.0
particle minecraft:end_rod ~ ~1 ~ 1.4 1.4 1.4 0.05 28
