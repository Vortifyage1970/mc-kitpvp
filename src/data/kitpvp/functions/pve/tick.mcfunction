# PVE 状态机（每刻，由 tick.mcfunction 在 #pve 非 0 时调用）
function kitpvp:pve/earth/tick
execute if entity @e[tag=kitpvp.arena_farmer] run function kitpvp:pve/reinforce
execute if entity @e[tag=kitpvp.arena_timed] run function kitpvp:pve/timed
# #pve: 0 空闲 / 1 战斗中 / 2 准备中
execute if score #pve kitpvp.game matches 2 run scoreboard players remove #pve_timer kitpvp.game 1
# 第 10 波（潜影贝干扰波）结束后，把场上所有潜影贝和飞行中的潜影弹清干净
execute if score #pve kitpvp.game matches 2 if score #pve_wave kitpvp.game matches 10 run function kitpvp:pve/clear_shells
execute if score #pve kitpvp.game matches 2 if score #pve_timer kitpvp.game matches ..0 run function kitpvp:pve/wave_start

execute if score #pve kitpvp.game matches 1 run function kitpvp:pve/count
execute if score #pve kitpvp.game matches 1 if score #pve_left kitpvp.game matches 0 run function kitpvp:pve/wave_clear

# 全员阵亡 → 失败（战斗与准备阶段都算）
execute if score #pve kitpvp.game matches 1..2 if score #pve_top kitpvp.game matches 1.. unless entity @a[tag=kitpvp.pve_fighting] run function kitpvp:pve/lose

# 手建场地 X 992–1015、Z 992–1009，四周各留 8 格；给跳跃、击飞留足高度。
execute as @e[tag=kitpvp.pve_mob] unless entity @s[x=984,y=39,z=984,dx=39,dy=31,dz=33] run function kitpvp:pve/leash

execute if score #pve kitpvp.game matches 1 run function kitpvp:pve/base_clock
execute as @e[tag=kitpvp.test_bee,tag=kitpvp.pve_mob] at @s run function kitpvp:pve/bee_aura
execute as @e[tag=kitpvp.test_campfire,tag=kitpvp.pve_mob,nbt={HurtTime:10s}] run data merge entity @s {Fire:100s}
function kitpvp:pve/hud
