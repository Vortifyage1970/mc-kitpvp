# PVE 状态机（每刻，由 tick.mcfunction 在 #pve 非 0 时调用）
function kitpvp:pve/earth/tick
execute if entity @e[tag=kitpvp.arena_farmer] run function kitpvp:pve/reinforce
execute if entity @e[tag=kitpvp.arena_timed] run function kitpvp:pve/timed
# #pve: 0 空闲 / 1 战斗中 / 2 准备中
execute if score #pve kitpvp.game matches 2 run scoreboard players remove #pve_timer kitpvp.game 1
execute if score #pve kitpvp.game matches 2 if score #pve_timer kitpvp.game matches ..0 run function kitpvp:pve/wave_start

execute if score #pve kitpvp.game matches 1 run function kitpvp:pve/count
execute if score #pve kitpvp.game matches 1 if score #pve_left kitpvp.game matches 0 run function kitpvp:pve/wave_clear

# 全员阵亡 → 失败（战斗与准备阶段都算）
execute if score #pve kitpvp.game matches 1..2 if score #pve_top kitpvp.game matches 1.. unless entity @a[tag=kitpvp.pve_fighting] run function kitpvp:pve/lose

# 跑出竞技场 / 掉下去的怪拉回来，避免它们卡在墙里或虚空里让这一波永远清不掉
execute as @e[tag=kitpvp.pve_mob] unless entity @s[x=993,y=46,z=993,dx=18,dy=14,dz=16] run function kitpvp:pve/leash

function kitpvp:pve/hud
