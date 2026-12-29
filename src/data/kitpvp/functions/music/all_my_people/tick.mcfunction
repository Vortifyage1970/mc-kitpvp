execute as @a[tag=nbs_allmypeopl] run scoreboard players operation @s nbs_allmypeopl += speed nbs_allmypeopl
execute as @a[tag=nbs_allmypeopl,tag=kitpvp.amp_lyric,limit=1] run function kitpvp:music/all_my_people/lyric/tick
execute as @a[tag=nbs_allmypeopl] at @s run function kitpvp:music/all_my_people/tree/0_2047
