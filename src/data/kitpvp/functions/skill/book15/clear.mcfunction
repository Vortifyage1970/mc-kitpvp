# 换职业/结算：摘属性、归零分数、解绑 bossbar
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b001
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b003
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-00000000b002
scoreboard players set @s kitpvp.bk_lv 0
scoreboard players set @s kitpvp.bk_acc 0
scoreboard players set @s kitpvp.bk_sw_pending 0
scoreboard players set @s kitpvp.bk_sfx 0
execute if score @s kitpvp.bk_slot matches 1 run bossbar set kitpvp:bk_s1 players
execute if score @s kitpvp.bk_slot matches 2 run bossbar set kitpvp:bk_s2 players
execute if score @s kitpvp.bk_slot matches 3 run bossbar set kitpvp:bk_s3 players
execute if score @s kitpvp.bk_slot matches 4 run bossbar set kitpvp:bk_s4 players
execute if score @s kitpvp.bk_slot matches 5 run bossbar set kitpvp:bk_s5 players
execute if score @s kitpvp.bk_slot matches 6 run bossbar set kitpvp:bk_s6 players
execute if score @s kitpvp.bk_slot matches 7 run bossbar set kitpvp:bk_s7 players
execute if score @s kitpvp.bk_slot matches 8 run bossbar set kitpvp:bk_s8 players
scoreboard players set @s kitpvp.bk_slot 0
