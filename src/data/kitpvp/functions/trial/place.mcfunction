# 由 tools/gen_trial.py 生成 —— 不要手改，改完跑一次工具。
# 按 #trial 清空体积并重放模板（统一 40×20×40，放之前先 forceload）
# ⚠ 不 forceload 会撞上「未加载区块 ⇒ fill / place template 静默空放」
execute if score #trial kitpvp.game matches 1 run forceload add 600 0 639 39
execute if score #trial kitpvp.game matches 1 run fill 600 64 0 639 83 39 minecraft:air
execute if score #trial kitpvp.game matches 1 run place template kitpvp:trial_range 600 64 0
execute if score #trial kitpvp.game matches 2 run forceload add 680 0 719 39
execute if score #trial kitpvp.game matches 2 run fill 680 64 0 719 83 39 minecraft:air
execute if score #trial kitpvp.game matches 2 run place template kitpvp:trial_arena 680 64 0
execute if score #trial kitpvp.game matches 3 run forceload add 600 80 639 119
execute if score #trial kitpvp.game matches 3 run fill 600 64 80 639 83 119 minecraft:air
execute if score #trial kitpvp.game matches 3 run place template kitpvp:trial_farm 600 64 80
execute if score #trial kitpvp.game matches 4 run forceload add 680 80 719 119
execute if score #trial kitpvp.game matches 4 run fill 680 64 80 719 83 119 minecraft:air
execute if score #trial kitpvp.game matches 4 run place template kitpvp:trial_sanctuary 680 64 80
execute if score #trial kitpvp.game matches 5 run forceload add 600 160 639 199
execute if score #trial kitpvp.game matches 5 run fill 600 64 160 639 83 199 minecraft:air
execute if score #trial kitpvp.game matches 5 run place template kitpvp:trial_village 600 64 160
execute if score #trial kitpvp.game matches 6 run forceload add 680 160 719 199
execute if score #trial kitpvp.game matches 6 run fill 680 64 160 719 83 199 minecraft:air
execute if score #trial kitpvp.game matches 6 run place template kitpvp:trial_cavern 680 64 160
execute if score #trial kitpvp.game matches 7 run forceload add 600 240 639 279
execute if score #trial kitpvp.game matches 7 run fill 600 64 240 639 83 279 minecraft:air
execute if score #trial kitpvp.game matches 7 run place template kitpvp:trial_hall 600 64 240
execute if score #trial kitpvp.game matches 8 run forceload add 680 240 719 279
execute if score #trial kitpvp.game matches 8 run fill 680 64 240 719 83 279 minecraft:air
execute if score #trial kitpvp.game matches 8 run place template kitpvp:trial_valley 680 64 240
execute if score #trial kitpvp.game matches 9 run forceload add 600 320 639 359
execute if score #trial kitpvp.game matches 9 run fill 600 64 320 639 83 359 minecraft:air
execute if score #trial kitpvp.game matches 9 run place template kitpvp:trial_arena1 600 64 320
execute if score #trial kitpvp.game matches 10 run forceload add 680 320 719 359
execute if score #trial kitpvp.game matches 10 run fill 680 64 320 719 83 359 minecraft:air
execute if score #trial kitpvp.game matches 10 run place template kitpvp:trial_arena2 680 64 320
execute if score #trial kitpvp.game matches 11 run forceload add 600 400 639 439
execute if score #trial kitpvp.game matches 11 run fill 600 64 400 639 83 439 minecraft:air
execute if score #trial kitpvp.game matches 11 run place template kitpvp:trial_arena3 600 64 400
execute if score #trial kitpvp.game matches 12 run forceload add 680 400 719 439
execute if score #trial kitpvp.game matches 12 run fill 680 64 400 719 83 439 minecraft:air
execute if score #trial kitpvp.game matches 12 run place template kitpvp:trial_snow 680 64 400
execute if score #trial kitpvp.game matches 13 run forceload add 600 480 639 519
execute if score #trial kitpvp.game matches 13 run fill 600 64 480 639 83 519 minecraft:air
execute if score #trial kitpvp.game matches 13 run place template kitpvp:trial_desert 600 64 480
execute if score #trial kitpvp.game matches 14 run forceload add 680 480 719 519
execute if score #trial kitpvp.game matches 14 run fill 680 64 480 719 83 519 minecraft:air
execute if score #trial kitpvp.game matches 14 run place template kitpvp:trial_ocean 680 64 480
