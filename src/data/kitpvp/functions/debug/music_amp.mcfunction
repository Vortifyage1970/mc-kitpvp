# 一键播放《all my people》+ 歌词（debug 用，给所有人播）
execute as @a run function kitpvp:music/all_my_people/stop
execute as @a run function kitpvp:music/all_my_people/play
tag @a add kitpvp.amp_lyric
function kitpvp:music/all_my_people/lyric/clear
schedule function kitpvp:music/all_my_people/lyric/ev_001 1t replace
tellraw @a [{"text":"[音乐] ","color":"aqua","bold":true},{"text":"all my people","color":"light_purple"}]
