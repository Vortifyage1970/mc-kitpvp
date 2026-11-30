execute as @e[tag=nbs_ymca] run scoreboard players operation @s nbs_ymca += speed nbs_ymca
execute as @e[tag=nbs_ymca,scores={nbs_ymca=27145..}] run function kitpvp:music/ymca/stop
execute as @e[tag=nbs_ymca] at @s run function kitpvp:music/ymca/tree/0_27144
execute as @e[tag=nbs_ymca] at @s run function kitpvp:music/ymca/lyrics
