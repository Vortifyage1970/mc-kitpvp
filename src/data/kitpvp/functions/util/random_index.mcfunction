# 只接受完整的等长区间，避免池子末尾的条目少一次命中机会。
scoreboard players set #draw_limit kitpvp.game 1024
scoreboard players operation #draw_limit kitpvp.game /= #pool_size kitpvp.game
scoreboard players operation #draw_limit kitpvp.game *= #pool_size kitpvp.game
scoreboard players set #draw_left kitpvp.game 16
function kitpvp:util/random_roll
scoreboard players operation #rng kitpvp.game %= #pool_size kitpvp.game
