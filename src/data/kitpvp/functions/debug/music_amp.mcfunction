# 一键播放《all my people》+ 歌词（debug 用，给所有人播）
execute as @a run function kitpvp:music/all_my_people/stop
execute as @a run function kitpvp:music/all_my_people/play
execute as @a[limit=1] run function kitpvp:music/all_my_people/lyric/start
tellraw @a [{"text":"[音乐] ","color":"aqua","bold":true},{"text":"all my people","color":"light_purple"}]
