# 保底进度条：value = 已抽 li_pity / 90 ×100（5% 步进），标题「已抽 N / 90」
scoreboard players set #li_pp kitpvp.game 0
execute if score @s kitpvp.li_pity matches 1.. run scoreboard players operation #li_pp kitpvp.game = @s kitpvp.li_pity
execute if score #li_pp kitpvp.game matches 1.. run scoreboard players operation #li_pp kitpvp.game *= #li_hundred kitpvp.game
execute if score #li_pp kitpvp.game matches 1.. run scoreboard players operation #li_pp kitpvp.game /= #li_ninety kitpvp.game
execute if score #li_pp kitpvp.game matches 101.. run scoreboard players set #li_pp kitpvp.game 100
execute if score @s kitpvp.ench_slot matches 1 run bossbar set kitpvp:li_s1 players @s
execute if score @s kitpvp.ench_slot matches 2 run bossbar set kitpvp:li_s2 players @s
execute if score @s kitpvp.ench_slot matches 3 run bossbar set kitpvp:li_s3 players @s
execute if score @s kitpvp.ench_slot matches 4 run bossbar set kitpvp:li_s4 players @s
execute if score @s kitpvp.ench_slot matches 5 run bossbar set kitpvp:li_s5 players @s
execute if score @s kitpvp.ench_slot matches 6 run bossbar set kitpvp:li_s6 players @s
execute if score @s kitpvp.ench_slot matches 7 run bossbar set kitpvp:li_s7 players @s
execute if score @s kitpvp.ench_slot matches 8 run bossbar set kitpvp:li_s8 players @s
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s1 value 0
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s2 value 0
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s3 value 0
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s4 value 0
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s5 value 0
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s6 value 0
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s7 value 0
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 0..4 run bossbar set kitpvp:li_s8 value 0
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s1 value 5
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s2 value 5
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s3 value 5
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s4 value 5
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s5 value 5
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s6 value 5
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s7 value 5
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 5..9 run bossbar set kitpvp:li_s8 value 5
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s1 value 10
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s2 value 10
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s3 value 10
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s4 value 10
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s5 value 10
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s6 value 10
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s7 value 10
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 10..14 run bossbar set kitpvp:li_s8 value 10
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s1 value 15
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s2 value 15
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s3 value 15
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s4 value 15
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s5 value 15
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s6 value 15
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s7 value 15
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 15..19 run bossbar set kitpvp:li_s8 value 15
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s1 value 20
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s2 value 20
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s3 value 20
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s4 value 20
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s5 value 20
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s6 value 20
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s7 value 20
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 20..24 run bossbar set kitpvp:li_s8 value 20
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s1 value 25
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s2 value 25
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s3 value 25
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s4 value 25
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s5 value 25
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s6 value 25
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s7 value 25
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 25..29 run bossbar set kitpvp:li_s8 value 25
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s1 value 30
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s2 value 30
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s3 value 30
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s4 value 30
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s5 value 30
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s6 value 30
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s7 value 30
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 30..34 run bossbar set kitpvp:li_s8 value 30
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s1 value 35
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s2 value 35
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s3 value 35
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s4 value 35
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s5 value 35
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s6 value 35
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s7 value 35
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 35..39 run bossbar set kitpvp:li_s8 value 35
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s1 value 40
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s2 value 40
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s3 value 40
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s4 value 40
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s5 value 40
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s6 value 40
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s7 value 40
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 40..44 run bossbar set kitpvp:li_s8 value 40
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s1 value 45
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s2 value 45
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s3 value 45
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s4 value 45
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s5 value 45
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s6 value 45
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s7 value 45
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 45..49 run bossbar set kitpvp:li_s8 value 45
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s1 value 50
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s2 value 50
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s3 value 50
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s4 value 50
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s5 value 50
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s6 value 50
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s7 value 50
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 50..54 run bossbar set kitpvp:li_s8 value 50
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s1 value 55
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s2 value 55
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s3 value 55
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s4 value 55
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s5 value 55
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s6 value 55
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s7 value 55
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 55..59 run bossbar set kitpvp:li_s8 value 55
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s1 value 60
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s2 value 60
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s3 value 60
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s4 value 60
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s5 value 60
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s6 value 60
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s7 value 60
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 60..64 run bossbar set kitpvp:li_s8 value 60
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s1 value 65
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s2 value 65
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s3 value 65
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s4 value 65
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s5 value 65
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s6 value 65
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s7 value 65
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 65..69 run bossbar set kitpvp:li_s8 value 65
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s1 value 70
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s2 value 70
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s3 value 70
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s4 value 70
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s5 value 70
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s6 value 70
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s7 value 70
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 70..74 run bossbar set kitpvp:li_s8 value 70
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s1 value 75
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s2 value 75
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s3 value 75
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s4 value 75
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s5 value 75
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s6 value 75
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s7 value 75
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 75..79 run bossbar set kitpvp:li_s8 value 75
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s1 value 80
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s2 value 80
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s3 value 80
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s4 value 80
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s5 value 80
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s6 value 80
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s7 value 80
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 80..84 run bossbar set kitpvp:li_s8 value 80
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s1 value 85
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s2 value 85
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s3 value 85
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s4 value 85
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s5 value 85
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s6 value 85
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s7 value 85
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 85..89 run bossbar set kitpvp:li_s8 value 85
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s1 value 90
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s2 value 90
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s3 value 90
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s4 value 90
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s5 value 90
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s6 value 90
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s7 value 90
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 90..94 run bossbar set kitpvp:li_s8 value 90
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s1 value 95
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s2 value 95
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s3 value 95
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s4 value 95
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s5 value 95
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s6 value 95
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s7 value 95
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 95..99 run bossbar set kitpvp:li_s8 value 95
execute if score @s kitpvp.ench_slot matches 1 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s1 value 100
execute if score @s kitpvp.ench_slot matches 2 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s2 value 100
execute if score @s kitpvp.ench_slot matches 3 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s3 value 100
execute if score @s kitpvp.ench_slot matches 4 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s4 value 100
execute if score @s kitpvp.ench_slot matches 5 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s5 value 100
execute if score @s kitpvp.ench_slot matches 6 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s6 value 100
execute if score @s kitpvp.ench_slot matches 7 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s7 value 100
execute if score @s kitpvp.ench_slot matches 8 if score #li_pp kitpvp.game matches 100..100 run bossbar set kitpvp:li_s8 value 100
execute if score @s kitpvp.ench_slot matches 1 run bossbar set kitpvp:li_s1 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
execute if score @s kitpvp.ench_slot matches 2 run bossbar set kitpvp:li_s2 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
execute if score @s kitpvp.ench_slot matches 3 run bossbar set kitpvp:li_s3 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
execute if score @s kitpvp.ench_slot matches 4 run bossbar set kitpvp:li_s4 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
execute if score @s kitpvp.ench_slot matches 5 run bossbar set kitpvp:li_s5 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
execute if score @s kitpvp.ench_slot matches 6 run bossbar set kitpvp:li_s6 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
execute if score @s kitpvp.ench_slot matches 7 run bossbar set kitpvp:li_s7 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
execute if score @s kitpvp.ench_slot matches 8 run bossbar set kitpvp:li_s8 name {"text":"抽卡保底 ","color":"light_purple","bold":true,"extra":[{"score":{"name":"@s","objective":"kitpvp.li_pity"},"color":"gold","bold":true},{"text":" / 90","color":"gray"}]}
