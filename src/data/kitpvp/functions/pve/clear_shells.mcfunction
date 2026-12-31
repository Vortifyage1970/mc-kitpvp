# 只在整局开场和结束清理。场内的潜影贝会跨波存活，不占第十波目标数。
execute in minecraft:overworld run kill @e[type=minecraft:shulker,tag=kitpvp.pve_mob]
execute in minecraft:overworld run kill @e[type=minecraft:shulker_bullet,tag=kitpvp.arena_shell_shot]
