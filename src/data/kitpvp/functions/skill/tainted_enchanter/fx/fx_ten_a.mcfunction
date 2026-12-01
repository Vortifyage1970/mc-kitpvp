scoreboard players operation #fx_m kitpvp.game = #fx_ten kitpvp.game
scoreboard players operation #fx_m kitpvp.game %= #fx_four kitpvp.game
execute if score #fx_ten kitpvp.game matches 1..39 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_spin3
execute if score #fx_ten kitpvp.game matches 40..44 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_clunk1
execute if score #fx_ten kitpvp.game matches 45..79 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_spin2
execute if score #fx_ten kitpvp.game matches 80..84 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_clunk2
execute if score #fx_ten kitpvp.game matches 85..119 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_spin1
execute if score #fx_ten kitpvp.game matches 120..129 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_tension
execute if score #fx_ten kitpvp.game matches 130..134 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_clunk3
execute if score #fx_ten kitpvp.game matches 135..200 run function kitpvp:skill/tainted_enchanter/fx/fx_ten_win
