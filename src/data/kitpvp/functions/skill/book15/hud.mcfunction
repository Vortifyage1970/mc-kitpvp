# 只清没人占的槽；有人占的交给 hud_show 原地写
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=1},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s1 players
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=2},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s2 players
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=3},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s3 players
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=4},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s4 players
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=5},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s5 players
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=6},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s6 players
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=7},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s7 players
execute unless entity @a[scores={kitpvp.kit=15,kitpvp.bk_slot=8},tag=!kitpvp.spectator] run bossbar set kitpvp:bk_s8 players
execute if score #state kitpvp.game matches 1 as @a[tag=!kitpvp.in_pve,scores={kitpvp.kit=15},tag=!kitpvp.spectator] at @s run function kitpvp:skill/book15/hud_show
execute as @a[tag=kitpvp.pve_fighting,tag=!kitpvp.spectator,scores={kitpvp.kit=15,kitpvp.alive=1}] at @s run function kitpvp:skill/book15/hud_show
