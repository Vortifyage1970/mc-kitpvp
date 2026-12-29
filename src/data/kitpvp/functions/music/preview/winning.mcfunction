function kitpvp:music/preview/stop
function kitpvp:music/winning/stop
function kitpvp:music/winning/play
execute if entity @s[tag=nbs_winning] run tag @s add kitpvp.preview_winning
execute if entity @s[tag=nbs_winning] run tag @s add kitpvp.preview
