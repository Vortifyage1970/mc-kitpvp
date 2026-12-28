# 开下一波（由 pve/tick 在准备倒计时归零时调用）
scoreboard players add #pve_wave kitpvp.game 1
execute if score #pve_wave kitpvp.game matches 9.. run function kitpvp:pve/win
execute if score #pve_wave kitpvp.game matches ..8 run scoreboard players set #pve kitpvp.game 1
execute if score #pve_wave kitpvp.game matches ..8 run scoreboard players set #pve_spot kitpvp.game 0
execute if score #pve_wave kitpvp.game matches 1 run function kitpvp:pve/wave/1
execute if score #pve_wave kitpvp.game matches 2 run function kitpvp:pve/wave/2
execute if score #pve_wave kitpvp.game matches 3 run function kitpvp:pve/wave/3
execute if score #pve_wave kitpvp.game matches 4 run function kitpvp:pve/wave/4
execute if score #pve_wave kitpvp.game matches 5 run function kitpvp:pve/wave/5
execute if score #pve_wave kitpvp.game matches 6 run function kitpvp:pve/wave/6
execute if score #pve_wave kitpvp.game matches 7 run function kitpvp:pve/wave/7
execute if score #pve_wave kitpvp.game matches 8 run function kitpvp:pve/wave/8
execute if score #pve_wave kitpvp.game matches ..8 run function kitpvp:pve/count
scoreboard players set #wave_left kitpvp.game 3600
