# 8 分钟归零时由 timer_tick 调用一次；此后 sudden_drop 自我调度
tellraw @a[tag=!kitpvp.in_pve] [{"text":"[!] ","color":"red","bold":true},{"text":"进入突然死亡模式！","color":"red","bold":true}]
playsound minecraft:entity.wither.spawn master @a[tag=!kitpvp.in_pve] ~ ~ ~ 1 1.5
effect give @a[tag=!kitpvp.in_pve] minecraft:glowing 10 0 true

execute as @a[tag=!kitpvp.in_pve,scores={kitpvp.alive=1},tag=kitpvp.selected] run tag @s add kitpvp.sudden_death

function kitpvp:game/sudden_drop
