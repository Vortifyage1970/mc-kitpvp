# 统一刻度：进度条永远以 800 刻为满条（主手 40 秒基准），换手只改速度不改刻度
scoreboard players set #bk_pct kitpvp.game 0
execute if score @s kitpvp.bk_acc matches 1.. run scoreboard players operation #bk_pct kitpvp.game = @s kitpvp.bk_acc
execute if score #bk_pct kitpvp.game matches 801.. run scoreboard players set #bk_pct kitpvp.game 800
execute if score #bk_pct kitpvp.game matches 1.. run scoreboard players operation #bk_pct kitpvp.game *= #bk_hundred kitpvp.game
execute if score #bk_pct kitpvp.game matches 1.. run scoreboard players operation #bk_pct kitpvp.game /= #bk_800 kitpvp.game
execute if score #bk_pct kitpvp.game matches 101.. run scoreboard players set #bk_pct kitpvp.game 100
execute if score @s kitpvp.bk_slot matches 1 run bossbar set kitpvp:bk_s1 players @s
execute if score @s kitpvp.bk_slot matches 2 run bossbar set kitpvp:bk_s2 players @s
execute if score @s kitpvp.bk_slot matches 3 run bossbar set kitpvp:bk_s3 players @s
execute if score @s kitpvp.bk_slot matches 4 run bossbar set kitpvp:bk_s4 players @s
execute if score @s kitpvp.bk_slot matches 5 run bossbar set kitpvp:bk_s5 players @s
execute if score @s kitpvp.bk_slot matches 6 run bossbar set kitpvp:bk_s6 players @s
execute if score @s kitpvp.bk_slot matches 7 run bossbar set kitpvp:bk_s7 players @s
execute if score @s kitpvp.bk_slot matches 8 run bossbar set kitpvp:bk_s8 players @s
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s1 value 0
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s2 value 0
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s3 value 0
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s4 value 0
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s5 value 0
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s6 value 0
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s7 value 0
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 0..9 run bossbar set kitpvp:bk_s8 value 0
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s1 value 10
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s2 value 10
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s3 value 10
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s4 value 10
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s5 value 10
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s6 value 10
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s7 value 10
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 10..19 run bossbar set kitpvp:bk_s8 value 10
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s1 value 20
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s2 value 20
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s3 value 20
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s4 value 20
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s5 value 20
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s6 value 20
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s7 value 20
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 20..29 run bossbar set kitpvp:bk_s8 value 20
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s1 value 30
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s2 value 30
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s3 value 30
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s4 value 30
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s5 value 30
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s6 value 30
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s7 value 30
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 30..39 run bossbar set kitpvp:bk_s8 value 30
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s1 value 40
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s2 value 40
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s3 value 40
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s4 value 40
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s5 value 40
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s6 value 40
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s7 value 40
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 40..49 run bossbar set kitpvp:bk_s8 value 40
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s1 value 50
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s2 value 50
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s3 value 50
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s4 value 50
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s5 value 50
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s6 value 50
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s7 value 50
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 50..59 run bossbar set kitpvp:bk_s8 value 50
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s1 value 60
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s2 value 60
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s3 value 60
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s4 value 60
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s5 value 60
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s6 value 60
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s7 value 60
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 60..69 run bossbar set kitpvp:bk_s8 value 60
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s1 value 70
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s2 value 70
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s3 value 70
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s4 value 70
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s5 value 70
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s6 value 70
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s7 value 70
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 70..79 run bossbar set kitpvp:bk_s8 value 70
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s1 value 80
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s2 value 80
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s3 value 80
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s4 value 80
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s5 value 80
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s6 value 80
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s7 value 80
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 80..89 run bossbar set kitpvp:bk_s8 value 80
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s1 value 90
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s2 value 90
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s3 value 90
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s4 value 90
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s5 value 90
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s6 value 90
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s7 value 90
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 90..99 run bossbar set kitpvp:bk_s8 value 90
execute if score @s kitpvp.bk_slot matches 1 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s1 value 100
execute if score @s kitpvp.bk_slot matches 2 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s2 value 100
execute if score @s kitpvp.bk_slot matches 3 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s3 value 100
execute if score @s kitpvp.bk_slot matches 4 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s4 value 100
execute if score @s kitpvp.bk_slot matches 5 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s5 value 100
execute if score @s kitpvp.bk_slot matches 6 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s6 value 100
execute if score @s kitpvp.bk_slot matches 7 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s7 value 100
execute if score @s kitpvp.bk_slot matches 8 if score #bk_pct kitpvp.game matches 100..109 run bossbar set kitpvp:bk_s8 value 100
function kitpvp:skill/book15/name_refresh
