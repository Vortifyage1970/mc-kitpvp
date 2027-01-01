scoreboard players set #box kitpvp.game 1
execute if score @s kitpvp.box matches 1..7 run scoreboard players operation #box kitpvp.game = @s kitpvp.box
execute unless score @s kitpvp.box matches 1..7 run function kitpvp:music/box/legacy
execute if score #box kitpvp.game matches 1 run function kitpvp:music/box/winning
execute if score #box kitpvp.game matches 2 run function kitpvp:music/box/inhuman
execute if score #box kitpvp.game matches 3 run function kitpvp:music/box/izanagi
execute if score #box kitpvp.game matches 4 run function kitpvp:music/box/stattrak
execute if score #box kitpvp.game matches 5 run function kitpvp:music/box/hana_bourei
execute if score #box kitpvp.game matches 6 run function kitpvp:music/box/bad_apple
execute if score #box kitpvp.game matches 7 run function kitpvp:music/box/blade
