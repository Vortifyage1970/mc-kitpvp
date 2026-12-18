# 生成一只（类型看 #pve_type），落点按 #pve_spot 在 6 个点之间轮转
scoreboard players add #pve_spot kitpvp.game 1
execute if score #pve_spot kitpvp.game matches 7.. run scoreboard players set #pve_spot kitpvp.game 1
execute if score #pve_spot kitpvp.game matches 1 positioned 996 50 995 run function kitpvp:pve/mob_dispatch
execute if score #pve_spot kitpvp.game matches 2 positioned 1006 50 995 run function kitpvp:pve/mob_dispatch
execute if score #pve_spot kitpvp.game matches 3 positioned 996 50 1005 run function kitpvp:pve/mob_dispatch
execute if score #pve_spot kitpvp.game matches 4 positioned 1006 50 1005 run function kitpvp:pve/mob_dispatch
execute if score #pve_spot kitpvp.game matches 5 positioned 1001 50 994 run function kitpvp:pve/mob_dispatch
execute if score #pve_spot kitpvp.game matches 6 positioned 1001 50 1006 run function kitpvp:pve/mob_dispatch
