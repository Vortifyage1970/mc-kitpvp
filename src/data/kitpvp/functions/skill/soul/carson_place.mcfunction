function kitpvp:fx/soul
kill @e[type=wither_skeleton,tag=kitpvp.soul_carson_token,distance=..0.1,limit=1,sort=nearest]
# 先确定使用者的队伍和 UUID，后续 20 刻不再依赖他的位置。
function kitpvp:util/team_index
execute if score #steam kitpvp.game matches 0 run function kitpvp:skill/chaos_arsonist/link
scoreboard players operation #caster kitpvp.ctid = @s kitpvp.ctid
function kitpvp:util/read_owner
summon minecraft:marker ~ ~ ~ {Tags:["kitpvp.soul_carson_marker","kitpvp.soul_carson_new"]}
scoreboard players operation @e[tag=kitpvp.soul_carson_new,distance=..0.1] kitpvp.tep_pid = @s kitpvp.tep_pid
execute as @e[tag=kitpvp.soul_carson_new,distance=..0.1] run function kitpvp:skill/soul/carson_anchor
title @s actionbar {"text":"魂石·纵火：1 秒内召来 5 只暴徒","color":"red"}
execute at @s run playsound minecraft:entity.blaze.shoot master @s ~ ~ ~ 0.8 0.9
