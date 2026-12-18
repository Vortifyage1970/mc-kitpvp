# PVE 里死亡 = 出局观战，不扣命、不回大厅
tag @s remove kitpvp.pve_fighting
tag @s add kitpvp.pve_dead
scoreboard players set @s kitpvp.alive 0
gamemode spectator @s
tp @s 1001.5 55 1000.5 0 30
tellraw @s [{"text":"[尸潮] ","color":"red","bold":true},{"text":"你出局了，先看着队友打。","color":"gray"}]
