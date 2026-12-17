# 按 #trial 清空体积并重放对应模板（试炼场地统一 40×14×40）
# ⚠ 必须先 forceload：换图瞬间那块区块可能没加载，fill / place template 会静默空放（见 04「未加载区块」）
#    解除 forceload 在 trial/leave，这样玩家在场地里时区块一直在，走人后才释放
execute if score #trial kitpvp.game matches 1 run forceload add 600 0 639 39
execute if score #trial kitpvp.game matches 1 run fill 600 64 0 639 77 39 minecraft:air
execute if score #trial kitpvp.game matches 1 run place template kitpvp:trial_range 600 64 0
execute if score #trial kitpvp.game matches 2 run forceload add 680 0 719 39
execute if score #trial kitpvp.game matches 2 run fill 680 64 0 719 77 39 minecraft:air
execute if score #trial kitpvp.game matches 2 run place template kitpvp:trial_arena 680 64 0
execute if score #trial kitpvp.game matches 3 run forceload add 600 80 639 119
execute if score #trial kitpvp.game matches 3 run fill 600 64 80 639 77 119 minecraft:air
execute if score #trial kitpvp.game matches 3 run place template kitpvp:trial_farm 600 64 80
execute if score #trial kitpvp.game matches 4 run forceload add 680 80 719 119
execute if score #trial kitpvp.game matches 4 run fill 680 64 80 719 77 119 minecraft:air
execute if score #trial kitpvp.game matches 4 run place template kitpvp:trial_sanctuary 680 64 80
