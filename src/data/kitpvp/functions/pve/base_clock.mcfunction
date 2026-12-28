scoreboard players operation #seconds kitpvp.game = #wave_left kitpvp.game
function kitpvp:pve/seconds
scoreboard players remove #wave_left kitpvp.game 1
execute if score #wave_left kitpvp.game matches ..0 run function kitpvp:pve/timeout
