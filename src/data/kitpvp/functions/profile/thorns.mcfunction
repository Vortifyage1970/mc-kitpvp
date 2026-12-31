# 本函数以死者为中心执行；4 格内有存活的带荆棘职业 → 判定反伤击杀
scoreboard players set #tk kitpvp.game 0
execute if entity @a[distance=..4,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,scores={kitpvp.alive=1,kitpvp.kit=68}] run scoreboard players set #tk kitpvp.game 1
execute if score #tk kitpvp.game matches 0 if entity @a[distance=..4,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,scores={kitpvp.alive=1,kitpvp.kit=25}] run scoreboard players set #tk kitpvp.game 1
execute if score #tk kitpvp.game matches 1 as @a[distance=..4,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,scores={kitpvp.alive=1,kitpvp.kit=68},limit=1] run advancement grant @s only kitpvp:profile/ev/thorns_kill
execute unless score #tk kitpvp.game matches 1 as @a[distance=..4,tag=kitpvp.selected,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,scores={kitpvp.alive=1,kitpvp.kit=25},limit=1] run advancement grant @s only kitpvp:profile/ev/thorns_kill
