# 升级念诗：16 句里随机一句（每句在 poem_N.mcfunction 里改 text 即可）
scoreboard players set #bk_p kitpvp.game 0
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_p kitpvp.game 1
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_p kitpvp.game 2
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_p kitpvp.game 4
execute if predicate kitpvp:random/1in2 run scoreboard players add #bk_p kitpvp.game 8
execute if score #bk_p kitpvp.game matches 0 run function kitpvp:skill/book15/poem_1
execute if score #bk_p kitpvp.game matches 1 run function kitpvp:skill/book15/poem_2
execute if score #bk_p kitpvp.game matches 2 run function kitpvp:skill/book15/poem_3
execute if score #bk_p kitpvp.game matches 3 run function kitpvp:skill/book15/poem_4
execute if score #bk_p kitpvp.game matches 4 run function kitpvp:skill/book15/poem_5
execute if score #bk_p kitpvp.game matches 5 run function kitpvp:skill/book15/poem_6
execute if score #bk_p kitpvp.game matches 6 run function kitpvp:skill/book15/poem_7
execute if score #bk_p kitpvp.game matches 7 run function kitpvp:skill/book15/poem_8
execute if score #bk_p kitpvp.game matches 8 run function kitpvp:skill/book15/poem_9
execute if score #bk_p kitpvp.game matches 9 run function kitpvp:skill/book15/poem_10
execute if score #bk_p kitpvp.game matches 10 run function kitpvp:skill/book15/poem_11
execute if score #bk_p kitpvp.game matches 11 run function kitpvp:skill/book15/poem_12
execute if score #bk_p kitpvp.game matches 12 run function kitpvp:skill/book15/poem_13
execute if score #bk_p kitpvp.game matches 13 run function kitpvp:skill/book15/poem_14
execute if score #bk_p kitpvp.game matches 14 run function kitpvp:skill/book15/poem_15
execute if score #bk_p kitpvp.game matches 15 run function kitpvp:skill/book15/poem_16
