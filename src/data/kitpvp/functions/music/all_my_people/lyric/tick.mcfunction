# 每刻推进歌词时间轴（只对带 tag 的玩家）
execute as @a[tag=kitpvp.amp_lyric] run scoreboard players add @s kitpvp.amp_lyr_t 1
execute as @a[tag=kitpvp.amp_lyric] at @s run function kitpvp:music/all_my_people/lyric/dispatch
