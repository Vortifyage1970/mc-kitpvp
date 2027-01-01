execute if entity @s[tag=kitpvp.preview_winning] run function kitpvp:music/winning/stop
tag @s remove kitpvp.preview_winning
execute if entity @s[tag=kitpvp.preview_izanagi] run function mvpmusic:izanagi/stop
tag @s remove kitpvp.preview_izanagi
execute if entity @s[tag=kitpvp.preview_inhuman] run function mvpmusic:inhuman/stop
tag @s remove kitpvp.preview_inhuman
execute if entity @s[tag=kitpvp.preview_hana_bourei] run function kitpvp:mvpmusic/hana_bourei/stop
tag @s remove kitpvp.preview_hana_bourei
execute if entity @s[tag=kitpvp.preview_bad_apple] run function kitpvp:mvpmusic/bad_apple/stop
tag @s remove kitpvp.preview_bad_apple
execute if entity @s[tag=kitpvp.preview_blade] run function kitpvp:mvpmusic/blade/stop
tag @s remove kitpvp.preview_blade
tag @s remove kitpvp.preview
