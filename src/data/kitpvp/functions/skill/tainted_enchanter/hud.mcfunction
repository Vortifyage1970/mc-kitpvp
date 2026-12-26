# 里·附魔师 HUD：只保留一条「保底进度」条（li_s1..8），li_a/li_p 全部解绑
# ★ 不要每刻把条全清再重挂（客户端会重播出现动画）
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=1},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s1 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=2},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s2 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=3},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s3 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=4},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s4 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=5},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s5 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=6},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s6 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=7},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s7 players
execute unless entity @a[scores={kitpvp.kit=99,kitpvp.ench_slot=8},tag=!kitpvp.spectator] run bossbar set kitpvp:li_s8 players
execute if score #state kitpvp.game matches 1 as @a[tag=!kitpvp.in_pve,scores={kitpvp.kit=99},tag=!kitpvp.spectator] at @s run function kitpvp:skill/tainted_enchanter/hud_show
execute as @a[tag=kitpvp.pve_fighting,tag=!kitpvp.spectator,scores={kitpvp.kit=99,kitpvp.alive=1}] at @s run function kitpvp:skill/tainted_enchanter/hud_show
