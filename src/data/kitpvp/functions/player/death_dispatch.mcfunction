# 先推进 death_seen 再转 on_death，防止每刻重复触发
scoreboard players operation @s kitpvp.death_seen = @s kitpvp.death_detect
execute if score #state kitpvp.game matches 1 if entity @s[tag=kitpvp.selected,tag=!kitpvp.in_lobby,tag=!kitpvp.in_trial,tag=!kitpvp.in_pve,scores={kitpvp.kit=80,kitpvp.alive=1}] run tag @s add kitpvp.downed
execute unless entity @s[tag=kitpvp.downed] run function kitpvp:player/on_death
