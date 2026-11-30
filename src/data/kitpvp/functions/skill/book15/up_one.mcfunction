# 10 级起：五件里随机一件 +1（用当前等级取模，保证均匀）
scoreboard players set #bk_5 kitpvp.game 5
scoreboard players operation #bk_pick kitpvp.game = @s kitpvp.bk_lv
scoreboard players operation #bk_pick kitpvp.game %= #bk_5 kitpvp.game
execute if score #bk_pick kitpvp.game matches 0 run function kitpvp:skill/book15/roll_sword
execute if score #bk_pick kitpvp.game matches 1 run function kitpvp:skill/book15/roll_head
execute if score #bk_pick kitpvp.game matches 2 run function kitpvp:skill/book15/roll_chest
execute if score #bk_pick kitpvp.game matches 3 run function kitpvp:skill/book15/roll_legs
execute if score #bk_pick kitpvp.game matches 4 run function kitpvp:skill/book15/roll_feet
