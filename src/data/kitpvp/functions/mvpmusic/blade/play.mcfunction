tag @s add nbs_blade_h53x
scoreboard players add @s nbs_blade_h53x 0
execute unless score @s nbs_blade_h53x_t matches -2147483648..2147483647 run scoreboard players set @s nbs_blade_h53x_t -1
scoreboard players add @s nbs_blade_h53x_s 0
execute if score @s nbs_blade_h53x_s matches ..0 run scoreboard players set @s nbs_blade_h53x_s 133
