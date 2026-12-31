tag @s add nbs_badap_ekf1
scoreboard players add @s nbs_badap_ekf1 0
execute unless score @s nbs_badap_ekf1_t matches -2147483648..2147483647 run scoreboard players set @s nbs_badap_ekf1_t -1
scoreboard players add @s nbs_badap_ekf1_s 0
execute if score @s nbs_badap_ekf1_s matches ..0 run scoreboard players set @s nbs_badap_ekf1_s 74
