# 换职业/结算：摘属性、归零分数、bossbar 由 player/release_hud 解绑
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b001
attribute @s minecraft:generic.movement_speed modifier remove 00000000-0000-0000-0000-00000000b003
attribute @s minecraft:generic.attack_damage modifier remove 00000000-0000-0000-0000-00000000b002
scoreboard players set @s kitpvp.bk_lv 0
scoreboard players set @s kitpvp.bk_acc 0
scoreboard players set @s kitpvp.bk_sw_pending 0
scoreboard players set @s kitpvp.bk_sfx 0
