execute if entity @s[tag=kitpvp.preview_winning] run function kitpvp:music/winning/stop
tag @s remove kitpvp.preview_winning
execute if entity @s[tag=kitpvp.preview_izanagi] run function mvpmusic:izanagi/stop
tag @s remove kitpvp.preview_izanagi
execute if entity @s[tag=kitpvp.preview_inhuman] run function mvpmusic:inhuman/stop
tag @s remove kitpvp.preview_inhuman
tag @s remove kitpvp.preview
