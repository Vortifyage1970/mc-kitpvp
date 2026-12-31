tag @s add nbs_HanaB_xe1s
scoreboard players add @s nbs_HanaB_xe1s 0
execute unless score @s nbs_HanaB_xe1s_t matches -2147483648..2147483647 run scoreboard players set @s nbs_HanaB_xe1s_t -1
scoreboard players add @s nbs_HanaB_xe1s_s 0
execute if score @s nbs_HanaB_xe1s_s matches ..0 run scoreboard players set @s nbs_HanaB_xe1s_s 49
