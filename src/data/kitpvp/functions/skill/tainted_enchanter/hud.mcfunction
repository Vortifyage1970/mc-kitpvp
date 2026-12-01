# 里·附魔师 HUD：只保留一条「保底进度」条（li_s1..8），li_a/li_p 全部解绑
# ★ 不要每刻把条全清再重挂（客户端会重播出现动画）
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=1},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s1 players
bossbar set kitpvp:li_a1 players
bossbar set kitpvp:li_p1 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=2},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s2 players
bossbar set kitpvp:li_a2 players
bossbar set kitpvp:li_p2 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=3},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s3 players
bossbar set kitpvp:li_a3 players
bossbar set kitpvp:li_p3 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=4},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s4 players
bossbar set kitpvp:li_a4 players
bossbar set kitpvp:li_p4 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=5},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s5 players
bossbar set kitpvp:li_a5 players
bossbar set kitpvp:li_p5 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=6},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s6 players
bossbar set kitpvp:li_a6 players
bossbar set kitpvp:li_p6 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=7},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s7 players
bossbar set kitpvp:li_a7 players
bossbar set kitpvp:li_p7 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=8},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s8 players
bossbar set kitpvp:li_a8 players
bossbar set kitpvp:li_p8 players
execute if score #state kitpvp.game matches 1 as @a[scores={kitpvp.kit=99},tag=!kitpvp.spectator] at @s run function kitpvp:skill/tainted_enchanter/hud_show
