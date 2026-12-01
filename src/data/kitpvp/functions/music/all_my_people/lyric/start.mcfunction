# 起播歌词：摘掉旧 tag → 清旧链 → 认领自己 → 排第一句
tag @a remove kitpvp.amp_lyric
tag @s add kitpvp.amp_lyric
function kitpvp:music/all_my_people/lyric/clear
schedule function kitpvp:music/all_my_people/lyric/ev_001 1t replace
