function kitpvp:fx/soul
# 队伍跟着主人走：他已经在炮台 / 阴兵 / 生灵 / 炸弹兵某套队里就沿用，否则才开一个农民槽（绝不无脑改成 farmer_N —— 那会把他原有的召唤物变成敌人，见 04 §十五）
function kitpvp:util/team_index
execute if score #steam kitpvp.game matches 0 run function kitpvp:skill/tainted_farmer/team_slot
function kitpvp:util/team_index

kill @e[type=zombie_villager,tag=kitpvp.soul_farm_token,distance=..0.1,limit=1,sort=nearest]
function kitpvp:summon/soul_farm_leader

scoreboard players operation @e[tag=kitpvp.team_new] kitpvp.tf_owner = #steam kitpvp.game
execute if entity @s[type=player] run function kitpvp:util/read_owner
execute if entity @s[type=player] as @e[tag=kitpvp.team_new,tag=!kitpvp.wave_unit,tag=!kitpvp.pve_mob] run function kitpvp:util/bind_owner
function kitpvp:util/team_join

# 兵源节奏与里农夫一致：两条 12 秒的波次（错开 6 秒）
execute unless score #tf_wave kitpvp.game matches 1.. run scoreboard players set #tf_wave kitpvp.game 240
execute unless score #tf_wave2 kitpvp.game matches 1.. run scoreboard players set #tf_wave2 kitpvp.game 120

tellraw @a [{"text":"❖ ","color":"gold","bold":true},{"text":"农夫魂石·起义","color":"dark_green","bold":true},{"text":" ❖","color":"gold","bold":true}]
execute as @a at @s run playsound minecraft:entity.evoker.prepare_summon master @s ~ ~ ~ 0.8 0.9
title @s actionbar {"text":"魂石·起义：召唤 20 血起义领袖","color":"green"}
