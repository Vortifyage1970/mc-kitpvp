# 只检查自己的巨人，提前死亡与自然到期共用一次收尾。
scoreboard players operation #cast kitpvp.mars_link = @s kitpvp.mars_link
scoreboard players set #live kitpvp.mars_link 0
execute as @e[tag=kitpvp.soul_mars_giant] if score @s kitpvp.mars_link = #cast kitpvp.mars_link run scoreboard players set #live kitpvp.mars_link 1
execute if score #live kitpvp.mars_link matches 0 run scoreboard players set @s kitpvp.soul_mars_timer 0
execute if score @s kitpvp.soul_mars_timer matches 1.. run scoreboard players remove @s kitpvp.soul_mars_timer 1
execute if score @s kitpvp.soul_mars_timer matches 1.. run function kitpvp:skill/soul/mars_wild_tick
execute if score @s kitpvp.soul_mars_timer matches ..0 run function kitpvp:skill/soul/mars_expire
